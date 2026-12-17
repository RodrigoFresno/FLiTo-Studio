# FLiTo Studio

A mobile-friendly access project for **Apple's original FLiTo implementation**. The complete upstream source is pinned as a Git submodule at `vendor/ml-flito`; this repository does not replace the model, inference pipeline, viewer, mesh decoders, or export code with a mock implementation.

**Upstream:** https://github.com/apple-aiml-research/ml-flito  
**Pinned upstream revision:** `8eb704e8fc34c09b86e939cfe105ced95a1cb78c`

## What is included

The upstream application already provides the FastAPI web demo and its original interface. Its documented capabilities include:

- Image-to-3D generation with the released FLiTo one-step and four-step checkpoints, plus the LiTo flow-matching teacher.
- Loading multiple checkpoints for side-by-side comparison.
- Interactive 3D Gaussian viewing and export to `.spz` or `.ply`.
- SDF mesh generation and `.glb` export.
- Optional PBR mesh preview (upstream marks this feature as work in progress).
- Background removal, with the upstream model's separate license and terms.
- Original model menu and inference controls.

See the upstream README for the complete, authoritative options and technical documentation. This project deliberately keeps that implementation intact rather than reimplementing its features.

## Important hardware limitation

The official demo supports **macOS 14+ on Apple silicon** or **Linux with a supported NVIDIA GPU**. Windows is not an officially documented inference target. On Windows, use WSL2 with Ubuntu and working NVIDIA GPU/CUDA passthrough; the iPhone or Windows browser acts as a client while a compatible machine performs inference.

GitHub Pages cannot run this model. This repository contains setup scripts, not a hosted GPU service. A compatible machine or separately provisioned GPU server must be running the original FastAPI application.

## Get the complete source

Clone with submodules (required):

```bash
git clone --recurse-submodules https://github.com/RodrigoFresno/FLiTo-Studio.git
cd FLiTo-Studio
```

If you already cloned without submodules:

```bash
git submodule update --init --recursive
```

## Start on macOS (Apple silicon)

Requires macOS 14 or later. From the repository root:

```bash
bash scripts/start-macos.sh
```

The first setup downloads dependencies and several large model assets. The upstream README documents optional Metal acceleration and PBR mesh setup.

## Start on Linux with NVIDIA GPU

Requires a supported NVIDIA GPU and a CUDA 12.8-capable driver (the upstream README documents the tested GPU architectures):

```bash
bash scripts/start-linux-gpu.sh
```

The first setup compiles CUDA extensions and downloads several gigabytes of model/dependency assets. Setup can take a while. The script uses the upstream inference-only Pixi environment.

## Start from Windows using WSL2

Install WSL2 with Ubuntu, Git inside Ubuntu, and NVIDIA CUDA support inside WSL2 first. Then open PowerShell in this repository folder and run:

```powershell
.\scripts\start-wsl2.ps1
```

If WSL2 cannot see the GPU with `nvidia-smi`, fix the WSL/NVIDIA setup before launching FLiTo. Native Windows inference is not claimed or emulated here.

## Open the web interface

The original FastAPI server listens on port `7860` by default. On the machine running FLiTo, open:

http://localhost:7860

For an iPhone on the same Wi-Fi network, the server machine must be reachable from the phone and its firewall must allow the port. Open `http://<LAN-IP-OF-THE-SERVER>:7860` in Safari. Do not expose this development server directly to the public internet; use a properly secured reverse proxy or private tunnel for remote access.

## Optional upstream features

The PBR mesh preview is disabled by default and is explicitly work in progress upstream. Follow Apple's setup instructions before enabling it. Background removal uses BRIA RMBG-2.0 by default and has separate non-commercial terms; the upstream demo documents how to accept its Hugging Face terms and configure alternatives.

## Licenses

Read [LICENSES.md](LICENSES.md) before using or redistributing anything. In particular, Apple's model license limits the model and model derivatives to non-commercial scientific research and academic development; it excludes commercial product/service use. The source-code license and model license are distinct.

## Updating the pinned upstream code

This project pins a specific upstream commit so that the wrapper remains reproducible. To update it intentionally:

```bash
cd vendor/ml-flito
git fetch origin
git checkout <reviewed-upstream-commit>
cd ../..
git add vendor/ml-flito
git commit -m "Update pinned Apple FLiTo source"
```

Always review upstream changes and their licenses before updating.
