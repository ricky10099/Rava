# CODEX_START.md

This file contains a recommended first prompt for starting Rava with Codex.

## Before starting

Place these files in the repository root:

```text
AGENTS.md
README.md
ROADMAP.md
CODEX_START.md
```

Open Codex from the Rava repository directory so the repository instructions are in scope.

## Recommended first prompt

Copy this into Codex:

> 我哋而家正式開始 Rava project。
>
> 先閱讀 repository root 嘅 `AGENTS.md`、`README.md` 同 `ROADMAP.md`，並遵守入面嘅 project rules。
>
> 今次只做 `ROADMAP.md` 嘅 **M0.0 — Repository bootstrap**，唔好提前做 Vulkan initialization，亦唔好一次過生成成個 engine architecture。
>
> 目標係建立一個最細、清晰、可以 build/run 嘅 C++23 + Premake project skeleton。
>
> 請先檢查現有 repository 狀態，再：
> 1. 建立必要嘅最小 folder/project structure；
> 2. 建立 Premake workspace；
> 3. 建立一個最小 `Sandbox` executable；
> 4. 開啟 C++23；
> 5. 加 Debug/Release configuration；
> 6. 加合理嘅 `.gitignore`；
> 7. 更新 README 入面實際嘅 project generation/build instructions；
> 8. 如果環境容許，實際 generate + build + run 去驗證。
>
> 呢個 milestone 暫時唔需要 GLFW、Vulkan、ImGui 或其他 third-party dependency。
>
> 做之前先用廣東話簡短講解你準備點做同點解；完成後亦用廣東話講解改咗啲咩、點樣驗證、有冇未驗證嘅地方。
>
> 保持 implementation 細同容易理解。唔好為未來可能需要嘅功能預先建立大量 abstraction。
>
> 完成而且驗證到 M0.0 definition of done 之後，先更新 `ROADMAP.md` 將 M0.0 標記完成。然後停止，唔好自動開始 M0.1。

## After M0.0

For subsequent work, use the same pattern:

> 閱讀 `AGENTS.md` 同 `ROADMAP.md`。今次只做下一個未完成 milestone。先檢查現況，用廣東話解釋 implementation plan；完成後 build/run/validate，更新 roadmap，然後停止。

For larger milestones, ask Codex to split the milestone into small sub-tasks and complete them sequentially without jumping to later milestones.

## Useful review prompt

After Codex implements a milestone, you can start a separate review pass:

> Review 今次 milestone 嘅 changes。唔好加新 feature。檢查 correctness、resource lifetime、ownership、error handling、Vulkan validation/synchronization（如果適用）、同有冇過度 abstraction。用廣東話解釋你發現嘅問題，然後只修正同今次 milestone 有關嘅問題。

## Learning prompt

When a Vulkan change works but you want to understand it better:

> 唔好改 code。用廣東話由 Rava 而家嘅 implementation 出發，解釋今個 milestone 引入嘅 Vulkan concepts。重點講 object lifetime、CPU/GPU responsibilities、同步、同點解我哋要用依家呢個設計。引用實際 file/class/function 名，唔好淨係講抽象 theory。
