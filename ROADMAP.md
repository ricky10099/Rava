# Rava Roadmap

## Goal

Build Rava as a learning-first C++23 game engine/framework using Vulkan, then use it to make a small 3D action game.

The renderer must be structured so a DirectX 12 backend can be added after the main project without requiring game code to be rewritten.

## Status legend

- `[ ]` Not started
- `[-]` In progress
- `[x]` Done

---

# Phase 0 — Foundation

## M0.0 — Repository bootstrap

**Goal:** Create a clean repository that can build a minimal C++23 executable.

**Status:** Done

Tasks:
- [x] Create Premake workspace.
- [x] Create initial folder structure.
- [x] Add a minimal `Sandbox` executable.
- [x] Configure Debug / Release builds.
- [x] Confirm C++23 is enabled.
- [x] Add basic `.gitignore`.
- [x] Document generation/build commands in `README.md`.

Definition of done:
- Premake generates the project.
- A minimal executable builds and runs.
- No Vulkan code yet.

---

## M0.1 — Core dependencies and window

**Goal:** Open a native window and establish basic engine startup/shutdown.

Tasks:
- [ ] Add GLFW.
- [ ] Add spdlog.
- [ ] Add GLM.
- [ ] Create minimal Engine/Core library.
- [ ] Initialize logging.
- [ ] Create a GLFW window.
- [ ] Handle clean shutdown.
- [ ] Add a basic application loop.

Definition of done:
- Rava opens a window.
- Log output shows startup and shutdown.
- Closing the window exits cleanly.

Learning focus:
- application lifetime;
- library/executable boundaries;
- ownership and RAII.

---

## M0.2 — Vulkan instance and diagnostics

**Goal:** Establish the first Vulkan connection without rendering yet.

Tasks:
- [ ] Add Vulkan SDK integration.
- [ ] Create Vulkan instance.
- [ ] Enable debug validation layers in Debug builds.
- [ ] Create debug messenger.
- [ ] Enumerate physical devices.
- [ ] Log selected GPU information.
- [ ] Destroy Vulkan objects correctly.

Definition of done:
- Application starts with Vulkan initialized.
- Selected GPU is logged.
- Debug validation is active.
- Shutdown produces no known validation errors.

Learning focus:
- Vulkan loader/instance;
- layers/extensions;
- object lifetime;
- validation workflow.

---

## M0.3 — Device, queues, and surface

**Goal:** Create the minimum Vulkan device context needed for presentation.

Tasks:
- [ ] Create GLFW Vulkan surface.
- [ ] Select physical device deliberately.
- [ ] Find required queue families.
- [ ] Create logical device.
- [ ] Retrieve graphics/present queues.
- [ ] Document why each required device extension is enabled.

Definition of done:
- Device and presentation surface initialize successfully.
- Required queues are available.
- No known validation errors.

Learning focus:
- physical vs logical device;
- queue families;
- presentation support.

---

## M0.4 — Swapchain and frame loop

**Goal:** Present frames to the window.

Tasks:
- [ ] Create swapchain.
- [ ] Create image views.
- [ ] Create per-frame synchronization.
- [ ] Acquire/present images.
- [ ] Handle resize/out-of-date swapchain.
- [ ] Clear the frame to a visible color.

Definition of done:
- Window continuously presents frames.
- Resize works.
- No known synchronization/validation errors.

Learning focus:
- swapchain lifecycle;
- semaphores/fences;
- frames in flight;
- resize handling.

---

## M0.5 — First triangle

**Goal:** Render the first triangle through Vulkan.

Tasks:
- [ ] Add HLSL shader source.
- [ ] Add DXC shader compilation to SPIR-V.
- [ ] Create shader modules.
- [ ] Create pipeline layout.
- [ ] Create graphics pipeline.
- [ ] Record command buffers.
- [ ] Draw triangle.
- [ ] Inspect one frame in RenderDoc.

Definition of done:
- A triangle is visible.
- Shader compilation is reproducible from the repo.
- RenderDoc capture shows the expected draw.
- No known validation errors.

Learning focus:
- shader stages;
- SPIR-V;
- pipeline state;
- command recording;
- draw calls.

---

## M0.6 — ImGui debug layer

**Goal:** Add an immediate-mode debug UI without letting it define engine architecture.

Tasks:
- [ ] Add Dear ImGui.
- [ ] Integrate GLFW + Vulkan backend.
- [ ] Add a small debug window.
- [ ] Display frame time/FPS and GPU name.

Definition of done:
- Triangle and ImGui render together.
- UI can be toggled.
- No known validation errors.

---

# Phase 1 — Minimal Rendering Library

## M1.0 — Establish rendering module boundaries

**Goal:** Refactor proven Vulkan code into a small rendering library architecture.

Tasks:
- [ ] Create `Rendering` / RHI-facing module.
- [ ] Create `RenderingVulkan` backend module.
- [ ] Identify Vulkan types that must not leak into high-level code.
- [ ] Introduce only abstractions justified by existing code.
- [ ] Keep Vulkan implementation visible enough for learning.

Definition of done:
- Sandbox/Game code does not issue Vulkan API calls.
- Vulkan-specific implementation is localized.
- Abstraction remains small and understandable.

---

## M1.1 — GPU buffers

**Goal:** Introduce real geometry data and VMA.

Tasks:
- [ ] Add VMA.
- [ ] Implement vertex buffers.
- [ ] Implement index buffers.
- [ ] Use staging/upload path where appropriate.
- [ ] Render indexed geometry.

Definition of done:
- Indexed geometry renders correctly.
- Resource ownership and destruction are explicit.

---

## M1.2 — Textures and resource binding

Tasks:
- [ ] Load an image.
- [ ] Upload texture to GPU.
- [ ] Create sampler.
- [ ] Introduce descriptor/resource binding required by the renderer.
- [ ] Render a textured object.

Definition of done:
- Textured geometry renders correctly.
- Binding lifetime is understood and documented.

---

## M1.3 — Camera and transforms

Tasks:
- [ ] Establish coordinate conventions.
- [ ] Add transform data.
- [ ] Add free-fly camera.
- [ ] Add view/projection matrices.
- [ ] Handle Vulkan projection conventions explicitly.

Definition of done:
- User can move through a 3D scene.

---

## M1.4 — glTF model loading

Tasks:
- [ ] Add tinygltf.
- [ ] Load mesh data from glTF 2.0.
- [ ] Load basic material/texture data.
- [ ] Render an external model.

Definition of done:
- A glTF model renders in the scene.

---

## M1.5 — Shader manager and development compilation

Tasks:
- [ ] Create a small ShaderManager.
- [ ] Hash or timestamp shader source.
- [ ] Compile HLSL -> SPIR-V only when needed.
- [ ] Cache generated SPIR-V.
- [ ] Add development-time shader hot reload.
- [ ] Recreate affected pipelines safely.

Definition of done:
- Editing a shader can update the running development build without restarting, where practical.

---

## M1.6 — Lighting

Tasks:
- [ ] Directional light.
- [ ] Basic diffuse/specular model first.
- [ ] Normal handling.
- [ ] Move toward physically based material inputs.

Definition of done:
- A lit 3D scene is visible and controllable.

---

## M1.7 — PBR

Tasks:
- [ ] Metallic/roughness workflow.
- [ ] Basic BRDF implementation.
- [ ] Correct linear/sRGB handling.
- [ ] Tone mapping baseline.

Definition of done:
- glTF PBR material renders plausibly.

---

## M1.8 — Shadow mapping

Tasks:
- [ ] Depth-only shadow pass.
- [ ] Shadow sampling.
- [ ] Bias handling.
- [ ] Basic PCF.

Definition of done:
- Directional light casts stable dynamic shadows.

---

# Phase 2 — Engine Runtime

## M2.0 — Runtime architecture pass

Goal:
- Separate engine, sandbox/game, rendering, and platform responsibilities based on proven needs.

---

## M2.1 — Minimal ECS

Implement only what the current game prototype needs:
- Entity
- Transform
- Camera
- MeshRenderer
- Light

Study EnTT concepts, but do not clone a full production ECS.

---

## M2.2 — Scene serialization

- Save/load scene.
- Stable entity/component serialization.
- Choose a simple readable development format.

---

## M2.3 — Asset manager

Manage:
- meshes;
- textures;
- shaders;
- materials.

Avoid premature async streaming.

---

## M2.4 — Time and simulation

- delta time;
- fixed timestep;
- interpolation where needed;
- frame pacing basics.

---

# Phase 3 — Rendering Growth

Only implement features that help the target game or teach a specific rendering concept.

Candidates:
- [ ] Forward+ or Deferred rendering — choose based on requirements.
- [ ] Post-processing.
- [ ] Bloom.
- [ ] Better tone mapping.
- [ ] Compute shaders.
- [ ] GPU particles.
- [ ] GPU culling.
- [ ] Tracy CPU/GPU profiling.
- [ ] Persistent Vulkan pipeline cache.
- [ ] Render graph once multiple passes make manual dependency handling painful.

Do not build the Render Graph simply because modern engines have one.

---

# Phase 4 — Editor / Tools

- [ ] Scene hierarchy.
- [ ] Inspector.
- [ ] Viewport.
- [ ] Transform gizmos.
- [ ] Asset inspection.
- [ ] Shader/asset reload controls.
- [ ] Debug rendering tools.

ImGui is sufficient for the first editor.

---

# Phase 5 — 3D Action Game

Target scope:
- small arena or compact level;
- one player character;
- movement;
- attack;
- dodge;
- health;
- a small number of enemy types;
- simple AI;
- physics/collision;
- animation;
- audio;
- win/lose loop.

Only add engine features when the game requires them.

Suggested later dependencies:
- Jolt Physics
- miniaudio

Definition of project success:
- The game is playable from start to finish.
- Rava's architecture is understandable to its author.
- Important Vulkan/GPU concepts have been implemented and debugged directly.
- Renderer code is sufficiently separated that a DirectX 12 backend can be explored as a post-project exercise.

---

# Post-project — DirectX 12 backend

This is intentionally outside the main roadmap.

Goals:
- Validate whether the RHI boundaries were useful.
- Implement `RenderingDirectX12`.
- Reuse the same HLSL source where practical.
- Compile HLSL to DXIL with DXC.
- Compare Vulkan and DX12 resource binding, synchronization, pipeline, and presentation models.
- Refactor shared RHI only where real differences expose a better abstraction.

Do NOT pre-build DirectX 12 abstractions during the Vulkan learning phases.
