# AGENTS.md — Rava

## Project identity

Rava is a learning-first C++23 game engine / game framework project.

The goal is to:
1. Build a small but real engine from scratch.
2. Learn Vulkan, GPU rendering, shaders, engine architecture, debugging, profiling, and asset/runtime design by implementing them.
3. Use the engine to build a simple 3D action game.
4. Keep the rendering architecture open to a future DirectX 12 backend without implementing DirectX 12 during the main project.

Do not turn Rava into a general-purpose Unreal/Unity replacement. Prefer the smallest architecture that supports the current milestone.

## Communication with the user

- Explain decisions primarily in Cantonese (廣東話), using English technical terms where they are clearer.
- Code, identifiers, filenames, commit messages, and technical documentation should remain in English unless there is a good reason otherwise.
- When introducing an important concept, explain:
  - what problem it solves;
  - why it is needed;
  - ownership/lifetime implications;
  - CPU/GPU synchronization implications when relevant;
  - why the chosen design is appropriate for the current milestone.
- Do not dump a large implementation without explaining the important parts.
- Keep explanations practical and tied to the code being changed.

## Learning-first rules

The user is building Rava partly to learn Vulkan and engine architecture.

Therefore:
- Do not hide important Vulkan concepts behind large abstractions before they have been implemented and understood.
- Prefer small, reviewable, compileable changes.
- Implement one milestone or one coherent sub-task at a time.
- Before adding a large abstraction, explain the concrete problem it solves.
- Avoid speculative systems that are not required by the current roadmap.
- Do not skip directly to a large third-party engine-style architecture.
- It is acceptable to refactor after a working implementation proves what abstraction is useful.

Target workflow:

```text
Understand problem
-> implement smallest working version
-> build
-> run / validate
-> explain
-> refactor only if justified
-> leave repository in a commit-worthy state
```

## Current platform scope

- Primary development platform: Windows 11 x64.
- Do not spend project time implementing Linux/macOS support during the initial project.
- Avoid unnecessary platform coupling where a clean boundary is easy, but do not create a large cross-platform layer just for hypothetical future support.

## Core technology stack

- Language: C++23
- Project generation: Premake
- Primary graphics API: Vulkan
- Future graphics API: DirectX 12, after the main project
- Windowing: GLFW
- Input: GLFW initially
- Debug/editor UI: Dear ImGui
- Math: GLM
- Logging: spdlog
- Vulkan memory allocation: Vulkan Memory Allocator (VMA)
- Model/scene asset interchange: glTF 2.0
- glTF loading: tinygltf initially
- Shader source language: HLSL
- Shader compiler: DXC
- Vulkan shader output: SPIR-V
- Future DirectX 12 shader output: DXIL
- GPU debugging: RenderDoc
- CPU/GPU profiling: Tracy
- Vulkan development tooling: Vulkan SDK and validation layers

Later, only when required by the roadmap:
- Physics: Jolt Physics
- Audio: miniaudio
- ECS: implement a small learning-oriented ECS first; EnTT may be studied as reference

Do not add physics, audio, a full ECS, scripting, networking, or editor complexity during early renderer milestones.

## Rendering architecture

Rendering must be implemented as libraries/modules, not embedded directly into the game executable.

Intended dependency direction:

```text
Game / Sandbox / Editor
        |
        v
      Engine
        |
        v
    Rendering
        |
        v
       RHI
        |
        v
 RenderingVulkan
```

Future:

```text
       RHI
      /   \
 Vulkan   DirectX12
```

DirectX 12 is NOT part of the initial implementation.

### RHI rule

High-level engine/game code must not depend directly on Vulkan types or functions.

Vulkan-specific implementation should remain inside the Vulkan backend.

Good conceptual boundaries include, when justified by real use:
- RenderDevice
- Buffer
- Texture
- Sampler
- Shader
- Pipeline
- CommandBuffer
- Swapchain
- resource binding / descriptor abstractions

Do not create all of these as elaborate interfaces on day one. Introduce them as actual rendering work demonstrates the need.

### Avoid API leakage

Avoid Vulkan types such as these outside Vulkan-specific implementation code unless a temporary learning milestone explicitly requires it:

```cpp
VkDevice
VkBuffer
VkImage
VkPipeline
VkCommandBuffer
```

Do not expose `vk*` calls through gameplay or generic engine code.

### Avoid fake API independence

Do not force Vulkan and hypothetical DirectX 12 concepts into a lowest-common-denominator abstraction.

The RHI should express concepts Rava actually needs.

When Vulkan and future DX12 behavior differs significantly, prefer:
- a useful common high-level operation;
- plus backend-specific implementation details internally.

## Shader strategy

Use HLSL as the canonical shader source.

Current Vulkan path:

```text
HLSL
 -> DXC
 -> SPIR-V
 -> Vulkan shader module
 -> Vulkan pipeline creation
```

Future DirectX 12 path:

```text
HLSL
 -> DXC
 -> DXIL
 -> DirectX 12 pipeline
```

Early milestones may compile shaders as a build step.

Later milestones should introduce:
- source hash/timestamp tracking;
- shader cache;
- development-time hot reload;
- pipeline management;
- Vulkan pipeline cache persistence where appropriate.

Do not build an AAA shader permutation system during the initial renderer.

## C++ engineering rules

- Use C++23.
- Prefer RAII.
- Prefer deterministic ownership and lifetime.
- Prefer `std::unique_ptr` for exclusive heap ownership.
- Use `std::shared_ptr` only when shared ownership is genuinely required.
- Avoid raw owning pointers.
- Avoid manual `new`/`delete` in normal engine code.
- Prefer value types where practical.
- Use `std::expected` where it makes error-returning APIs clearer.
- Use assertions for programmer invariants, not recoverable runtime failures.
- Log actionable errors with spdlog.
- Fatal initialization failures should fail clearly and cleanly.
- Avoid global mutable state unless the architecture genuinely requires it and the tradeoff is documented.
- Prefer explicit, readable code over clever metaprogramming.

## Coding style

Until a formatter/style configuration is committed, use these defaults:

- Types/classes/structs/enums: `PascalCase`
- Functions/methods: `PascalCase`
- Local variables and parameters: `camelCase`
- Private data members: `_name`
- Constants: `UPPER_SNAKE_CASE`
- Namespaces: `rava`, with nested namespaces where useful
- Header extension: `.hpp`
- Source extension: `.cpp`
- Use `#pragma once`
- Keep public headers minimal.
- Avoid unnecessary includes; prefer forward declarations where sensible.
- Do not create one-line wrapper classes with no real responsibility.
- Comments should explain why, constraints, or non-obvious behavior—not narrate obvious code.

If the repository later gains `.clang-format`, `.clang-tidy`, or an explicit style document, those take precedence.

## Math / coordinate conventions

Use these conventions unless a milestone explicitly documents a change:

- World up: +Y
- Angles: radians internally
- Use GLM consistently
- Make camera handedness and Vulkan clip/projection adjustments explicit in renderer code
- Do not silently mix conventions between gameplay, camera, import, and rendering systems

If a convention is not yet fully decided, stop before spreading assumptions widely and document the chosen convention in `docs/architecture/`.

## Dependencies

Premake generates projects; it is not the dependency manager.

For the initial project:
- prefer dependencies vendored under `ThirdParty/` or pinned with Git submodules;
- keep versions explicit;
- avoid adding a package manager unless it solves a concrete maintenance problem;
- do not upgrade dependencies casually while working on unrelated milestones.

## Validation requirements

For code-changing tasks, do as much of the following as the environment permits:

1. Generate/build the project.
2. Fix compilation errors introduced by the change.
3. Run relevant executable/tests.
4. Enable Vulkan validation layers in debug builds where applicable.
5. Treat new validation errors as defects unless explicitly understood and documented.
6. For rendering bugs, recommend/use RenderDoc where it provides useful evidence.
7. Do not claim runtime success if execution was not actually possible.

Clearly report:
- what was changed;
- what was built/run;
- any validation errors;
- anything not verified.

## Roadmap discipline

Read `ROADMAP.md` before starting milestone work.

Do not jump ahead unless the user explicitly asks.

At the end of a milestone:
- update its status in `ROADMAP.md`;
- record important architectural decisions if they affect future work;
- keep the next milestone small and concrete.

## Documentation

Keep documentation useful, not ceremonial.

Use:
- `README.md` for project overview and setup;
- `ROADMAP.md` for milestones and progress;
- `docs/architecture/` for durable architecture decisions once needed.

If a decision has lasting architectural consequences, document it briefly.

## When uncertain

Do not make a large irreversible design choice silently.

For small implementation details, choose the simplest reasonable option and continue.

For architecture choices that would spread through many modules, explain the tradeoff in Cantonese and prefer a minimal reversible design.
