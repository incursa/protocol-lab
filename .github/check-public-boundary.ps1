# Repository health only. Run from the checkout root with PowerShell 7.
$ErrorActionPreference = 'Stop'

# These are contract identifiers and asset names, never repository exceptions.
$publicTerms = @(
    'maintainers', 'package\.json', 'package-v[23]', 'v[23]', 'run-plan-v[12]', 'runner', 'ping', 'tls'
    'http[123]-core-scenarios', 'quic-transport-scenarios'
    'reference-(?:http[123]|quic)-test-executor(?:\.yaml)?'
    'reference-(?:http[123]|quic-transport)-implementation', 'reference-quic-transport(?:\.yaml)?'
    'brand(?:-master(?:-live-type)?)?', 'brand-tokens\.(?:css|json)'
    '(?:apple-touch-icon|favicon(?:-[\w-]+)?|github-[\w-]+|icon-\d+|lockup-[\w-]+|logo-[\w-]+|mark-[\w-]+|readme-header(?:-white)?|social-card)\.(?:png|ico|svg)'
) -join '|'

$octet = '(?:25[0-5]|2[0-4][0-9]|1[0-9]{2}|[0-9]{1,2})'
$network = "(?:10\.$octet|172\.(?:1[6-9]|2[0-9]|3[01])|192\.168|100\.(?:6[4-9]|[7-9][0-9]|1[01][0-9]|12[0-7]))"
$address = "(?<![\w.])$network\.$octet\.$octet(?!\w|\.\d)"

function Get-BoundaryViolation([string] $line, [string] $brandSvg = '') {
    foreach ($match in [regex]::Matches($line, '(?i)(?<![a-z0-9])(?<!--)protocol-lab-[a-z0-9_.-]+')) {
        $name = $match.Value.TrimEnd('.')
        if ($name -match '^protocol-lab-components(?:\.git)?$') { continue }
        $prefix = $line.Substring(0, $match.Index)
        # Accessible SVG IDs use the export's own filename stem.
        if ($brandSvg -and $name -in @("$brandSvg-title", "$brandSvg-desc") -and
            $prefix -match '(?:\bid="|\baria-labelledby="(?:[\w-]+ )?)$') { continue }
        if ($prefix -match '(?:incursa/|github\.com[/:][\w.-]+/)$' -or
            $name -notmatch "^protocol-lab-($publicTerms)$") {
            return 'repository reference'
        }
    }

    if ($line -match '[/\\]+(?:home|users|workspaces?|cu[r]sor|root)[/\\]+' -or
        $line -match '\b[a-z]:[/\\]+(?:repos|src|dev|projects|work)[/\\]+') {
        return 'local path'
    }
    if ($line -match '\bclickup\.com\b|(?<![a-z0-9])cu[-_][a-z0-9]+|\b86[a-z0-9]{7}\b') {
        return 'task reference'
    }
    foreach ($match in [regex]::Matches($line, $address)) {
        if ($line.Substring(0, $match.Index) -notmatch '\b(?:\w*version|release|build)\b["'']?\s*[:=]?\s*["'']?v?\s*$') {
            return 'private network address'
        }
    }
}

# Construct synthetic negative cases so the check can scan its own source.
$stem = 'protocol-lab-' + 'mark-color'
if ((Get-BoundaryViolation ('<svg aria-labelledby="' + $stem + '-title ' + $stem + '-desc">') $stem) -or
    (Get-BoundaryViolation ('<title id="' + $stem + '-title">') $stem) -or
    !(Get-BoundaryViolation ('<title id="' + $stem + '-title">')) -or
    !(Get-BoundaryViolation ('<desc id="' + $stem + '-other">') $stem) -or
    !(Get-BoundaryViolation ("incursa/$stem-title") $stem)) {
    throw 'Unexpected boundary result for a brand SVG identifier.'
}
$unknown = 'protocol-lab-' + 'example'
$rejected = @(
    $unknown, "https://github.com/incursa/$unknown.git", "incursa/$unknown"
    ('protocol-lab-components' + '-example'), ('incursa/' + 'protocol-lab-tls')
    ('incursa/' + 'protocol-lab-package-v3'), ('incursa/' + 'protocol-lab-v3')
    ('/home' + '/example'), ('/Users' + '/example'), ('/cu' + 'rsor/example')
    ('C:\' + 'Users\example'), ('C:\\' + 'Users\\example')
    ('https://app.clickup' + '.com/t/example'), ('CU-' + '123'), ('86' + 'abcdefg')
)
foreach ($prefix in '10.0', '172.16', '172.31', '192.168', '100.64', '100.127') {
    $rejected += "https://$prefix.0.1:443/"
}
foreach ($example in $rejected) {
    if (!(Get-BoundaryViolation $example)) { throw "Boundary check missed synthetic case: $example" }
}
$accepted = @(
    'incursa/protocol-lab', 'https://github.com/incursa/protocol-lab-components.git'
    'protocol-lab-package.json', 'protocol-lab-package-v3', 'protocol-lab-v2', 'protocol-lab-v3', 'protocol-lab-run-plan-v2'
    '192.0.2.1', '198.51.100.1', '203.0.113.1', '127.0.0.1', '0.0.0.0'
    '172.15.0.1', '172.32.0.1', '100.63.0.1', '100.128.0.1'
    'v10.1.2.3', 'version 10.0.0.1', '"packageVersion": "10.1.2.3"', '10.0.405'
)
foreach ($example in $accepted) {
    if (Get-BoundaryViolation $example) { throw "Boundary check rejected allowed case: $example" }
}

$files = (git ls-files -z) -join "`n"
if ($LASTEXITCODE -ne 0 -or !$files) { throw 'Cannot list tracked files.' }
$failed = $false
foreach ($file in $files.Split("`0", [StringSplitOptions]::RemoveEmptyEntries)) {
    if (Get-BoundaryViolation $file) {
        Write-Warning 'Boundary violation in a tracked file name.'
        $failed = $true
        continue
    }
    # Do not follow links outside the checkout.
    $item = Get-Item -LiteralPath $file -Force
    if ($item.LinkType) {
        $lines = @($item.LinkTarget)
    } else {
        $lines = [IO.File]::ReadLines($item.FullName)
    }
    $number = 0
    $brandSvg = if ($file -match '^assets/brand/[^/]+\.svg$') { $item.BaseName } else { '' }
    foreach ($line in $lines) {
        $number++
        if ($line.Contains("`0")) { break }
        $violation = Get-BoundaryViolation $line $brandSvg
        if ($violation) {
            Write-Warning "${file}:${number} $violation"
            $failed = $true
        }
    }
}
if ($failed) { throw 'Public boundary check failed.' }
Write-Host 'Public boundary tests and tracked file checks passed.'
