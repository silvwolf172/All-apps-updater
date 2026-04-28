# Winget (force + accepte tout)
winget upgrade --all `
  --accept-package-agreements `
  --accept-source-agreements `
  --include-unknown `
  --silent `
  --force

# Chocolatey (propre, sans sabotage)
choco upgrade all -y `
  --no-progress `
  --limit-output `
  --force

# Scoop (force reinstall si nécessaire)
scoop update --all
scoop status | ForEach-Object { scoop update $_.Name -f }

# npm (toujours un peu cowboy)
npm update -g --force --silent

# Rust
rustup update --no-self-update

# .NET
dotnet tool update --global `
  --verbosity quiet `
  --ignore-failed-sources