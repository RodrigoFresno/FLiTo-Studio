# Run from PowerShell in the FLiTo-Studio folder.
# Requires WSL2 Ubuntu, Git, and NVIDIA CUDA support inside WSL2.
$ErrorActionPreference = "Stop"
$WslRepo = (wsl wslpath -a (Get-Location).Path).Trim()
if (-not $WslRepo) { throw "Could not resolve this folder inside WSL2." }
wsl bash -lc "cd '$WslRepo' && git submodule update --init --recursive && bash scripts/start-linux-gpu.sh"
