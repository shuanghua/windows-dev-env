$packages = @(
    "wezterm",
    "starship",
    "ripgrep",
    "fd",
    "fzf",
    "zoxide",
    "bat",
    "eza"
)

foreach ($pkg in $packages) {
    if (!(scoop list | Select-String "^$pkg\s")) {
        Write-Host "Installing $pkg..."
        scoop install $pkg
    } else {
        Write-Host "$pkg already installed."
    }
}

scoop update *
