# Run from PowerShell in the FLiTo-Studio folder.
# Requires WSL2 Ubuntu, Git, and NVIDIA CUDA support inside WSL2.
$ErrorActionPreference = "Stop"
wsl bash -lc "cd '$((Get-Location).Path -replace '\\','/')' && git submodule update --init --recursive && bash scripts/start-linux-gpu.sh"
