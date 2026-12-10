# Symlinks settings.json and keybindings.json into VS Code's user folder.
# Needs an elevated PowerShell or Windows Developer Mode.
# An existing regular file is kept as <name>.bak.

$dest = Join-Path $env:APPDATA "Code\User"
New-Item -ItemType Directory -Force $dest | Out-Null

foreach ($name in "settings.json", "keybindings.json") {
    $target = Join-Path $dest $name
    $item = Get-Item $target -ErrorAction SilentlyContinue
    if ($item -and $item.LinkType) {
        Remove-Item $target
    } elseif ($item) {
        Move-Item $target "$target.bak" -Force
    }
    New-Item -ItemType SymbolicLink -Path $target -Target (Join-Path $PSScriptRoot $name) | Out-Null
    Write-Host "linked $name"
}
