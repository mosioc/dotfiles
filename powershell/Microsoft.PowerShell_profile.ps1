# Shared by PowerShell 7 and Windows PowerShell 5.1.
# Use the host's default prompt when Oh My Posh is unavailable.
if (Get-Command oh-my-posh -CommandType Application -ErrorAction SilentlyContinue) {
    $poshArgs = @('init', 'pwsh')
    if ($env:POSH_THEMES_PATH) {
        $poshTheme = Join-Path $env:POSH_THEMES_PATH 'powerlevel10k_lean.omp.json'
        if (Test-Path -LiteralPath $poshTheme -PathType Leaf) {
            $poshArgs += @('--config', $poshTheme)
        }
    }
    $poshInit = & oh-my-posh @poshArgs
    if ($LASTEXITCODE -eq 0 -and $poshInit) {
        Invoke-Expression ($poshInit -join [Environment]::NewLine)
    }
}

if (Import-Module PSReadLine -PassThru -ErrorAction SilentlyContinue) {
    Set-PSReadLineOption -HistorySaveStyle SaveIncrementally -MaximumHistoryCount 100000
    if ((Get-Command Set-PSReadLineOption).Parameters.ContainsKey('PredictionSource')) {
        Set-PSReadLineOption -PredictionSource History
    }

    if ((Get-Command fzf -CommandType Application -ErrorAction SilentlyContinue) -and
        (Import-Module PSFzf -PassThru -ErrorAction SilentlyContinue)) {
        Set-PsFzfOption -PSReadlineChordReverseHistory 'Ctrl+r'
    }
}

Import-Module posh-git -ErrorAction SilentlyContinue

if (Get-Command zoxide -CommandType Application -ErrorAction SilentlyContinue) {
    $zoxideInit = & zoxide init powershell
    if ($LASTEXITCODE -eq 0 -and $zoxideInit) {
        Invoke-Expression ($zoxideInit -join [Environment]::NewLine)
    }
}
