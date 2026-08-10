# Rava

Rava is a learning-first C++23 game engine / game framework built around Vulkan.

The project has two equal goals:

1. Build enough engine technology to create a small 3D action game.
2. Learn how modern rendering and game engines work by implementing the important systems directly.

Rava is **not** intended to become a general-purpose replacement for Unity, Unreal Engine, or Godot.

## Main stack

- C++23
- Premake
- Vulkan
- GLFW
- Dear ImGui
- GLM
- spdlog
- Vulkan Memory Allocator (VMA)
- HLSL + DXC -> SPIR-V
- glTF 2.0 + tinygltf
- RenderDoc
- Tracy

Later, when the game requires them:
- Jolt Physics
- miniaudio

## Rendering direction

The initial renderer is Vulkan-only, but rendering is designed as a library/backend boundary:

```text
Game / Sandbox / Editor
        |
      Engine
        |
    Rendering
        |
       RHI
        |
 RenderingVulkan
```

After the complete Vulkan/game project, a DirectX 12 backend may be added to validate the abstraction:

```text
       RHI
      /   \
 Vulkan   DirectX12
```

DirectX 12 must not be implemented during the initial project merely to prove abstraction.

## Shader direction

Canonical shader source is HLSL.

For Vulkan:

```text
HLSL -> DXC -> SPIR-V -> Vulkan
```

Future DirectX 12:

```text
HLSL -> DXC -> DXIL -> DirectX 12
```

## Development philosophy

```text
Make it work
-> understand it
-> validate it
-> refactor only when the code proves a need
```

Every major milestone should end with a visible, runnable result.

See:
- `AGENTS.md` — rules for Codex and project-level engineering decisions.
- `ROADMAP.md` — milestone plan and current progress.
- `CODEX_START.md` — suggested first Codex task.

## Platform

Initial target:
- Windows 11 x64

Cross-platform support is not an early goal.

## Prerequisites

- Visual Studio 2022 with the **Desktop development with C++** workload.
- A recent Premake 5 build with C++23 support available as `premake5` on `PATH`.

No third-party libraries are required for the repository bootstrap milestone.

## Generate, build, and run

Run these commands from the repository root in PowerShell:

```powershell
premake5 vs2022
msbuild Rava.sln /property:Configuration=Debug /property:Platform=x64
.\bin\Debug-windows-x86_64\Sandbox\Sandbox.exe
```

For a Release build, replace `Debug` with `Release` in both the `msbuild` command
and executable path.

If `msbuild` is not available in a regular PowerShell session, run the commands
from **Developer PowerShell for VS 2022** instead.

## Current repository layout

The layout intentionally contains only what the current milestone needs:

```text
Rava/
|-- AGENTS.md
|-- README.md
|-- ROADMAP.md
|-- CODEX_START.md
|-- premake5.lua
`-- Sandbox/
    `-- src/
        `-- Main.cpp
```

More modules will be introduced only when later milestones give them a concrete
responsibility.

## First milestone

Start with `M0.0 — Repository bootstrap` in `ROADMAP.md`.

Do not begin by generating the entire engine architecture.
