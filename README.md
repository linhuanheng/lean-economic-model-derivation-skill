# Economic Model Derivation with Lean

一个用于经济学与金融学理论模型推导的 Codex skill。它保留模型设定、个体最优化、均衡、比较静态和经济解释的完整流程，并在需要时用 Lean 4 与 Mathlib 核查关键数学命题。

*A Codex skill for economic model derivation, with optional Lean 4 formal verification of key claims.*

## 内容

- [`SKILL.md`](SKILL.md)：完整的单文件 skill，包含原版推导指南、各类模型的 Lean 证明目标、验证流程和代码示例。
- [`LeanExample.lean`](LeanExample.lean)：可运行的垄断厂商利润最大化证明，覆盖内点候选的可行性、全局最优性和边界解。
- `lakefile.toml`、`lean-toolchain`、`lake-manifest.json`：固定 Lean 4.36.0 与对应的 Mathlib 依赖，便于复现示例。

Lean 检查的是**形式化命题在所列假设下是否成立**。研究者仍需判断这些假设的经济含义，以及形式化命题是否准确表达研究问题。

## 使用 skill

将 `SKILL.md` 放入你的 Codex skills 目录，文件夹名设为 `economic-model-derivation-guidance`。常见位置为 `~/.codex/skills/economic-model-derivation-guidance/SKILL.md`；若你的环境使用其他 skills 根目录，以该环境的设置为准。

调用时可以给出模型、参数范围和希望核查的结论，例如：

> 用 economic-model-derivation-guidance 推导两厂商 Cournot 均衡，并用 Lean 验证非负产量、最佳反应和均衡唯一性。请同时交付 Markdown 推导与可编译的 Lean 文件。

只需要纸面推导时，明确说“只要 Markdown”；skill 不会强制生成 Lean 文件。

## 运行 Lean 示例

先安装 [Lean 4](https://lean-lang.org/install/)，然后在仓库根目录运行：

```sh
lake update
lake exe cache get
lake build
```

`LeanExample.lean` 中的证明已在 Lean 4.36.0 与 Mathlib v4.36.0 下检查通过。示例证明利润函数的最优产量；它不验证逆需求函数是否适合某个实际市场。

每次推送和 pull request 都会由 [Lean CI](.github/workflows/lean.yml) 重新构建示例。

## 贡献

欢迎提交 issue 或 pull request。新增模型时，请给出经济学设定、完整参数范围、纸面结论、对应 Lean 定理，以及实际编译结果；对未形式化的部分明确标注。

## 许可证

[MIT](LICENSE)
