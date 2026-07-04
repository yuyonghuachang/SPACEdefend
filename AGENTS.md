---

> **AI 助手系统指令** — 处理此项目时，**必须全程使用中文进行思考**。仅在代码、技术术语、文件路径、工具、引用文档中的内容、调用参数的必要场景中使用英文。

---

## 最高优先级约束

- **必须使用中文思考**：同上。
- **不得修改 `addons/` 目录**：所有插件（`godot_mcp`、`gut`）均为外部依赖，绝不修改。
- **完整性承诺**：绝不交付桩代码、占位符或 `TODO:`。未完成就是失败。
- **默认行动原则**：能从工具或仓库上下文获取答案时，直接行动而非请求确认。
- **从根源修复**：修复时删除过时代码，不留残余注释、别名或重导出。
- **禁止编辑非代码文本文件**：`.tscn`、`.tres`、`.res`、`.import`、`project.godot`、`export_presets.cfg` 必须通过 MCP 编辑器工具修改。`.gd` 可直接编辑。
- **验证再交付**：非琐碎工作必须经过验证（运行测试/项目/审计）。
- **不要关闭编辑器**：Godot 编辑器是 MCP 工具链的基础，保持运行。
- **不要实现网络功能**：单人离线游戏，不涉及 ENet/多人同步。

## 项目事实（已验证）

| 项目 | 值 |
|---|---|
| 引擎 | Godot 4.6, Forward Plus (D3D12), Jolt Physics 3D |
| 编辑器工具链 | Godot MCP Native v1.0.6 (HTTP 9080) + GUT v9.6.0 |
| Autoload | `MCPRuntimeProbe`（仅此一个） |
| 显示 | 1152×648, stretch=disabled, aspect=keep |
| 游戏类型 | 单人离线，工厂自动化+飞船设计+星图殖民+战术战斗 |
| 项目状态 | **策划阶段 — 无游戏代码，仅安装了 addons 和 project.godot** |

## 文档参考

| 项目 | 官方文档 / 仓库 |
|---|---|
| **Godot 4.6** | https://docs.godotengine.org/en/4.6/ |
| **Godot MCP Native v1.0.6** | `addons/godot_mcp/docs/current/` + https://github.com/yurineko73/Godot-MCP-Native |
| **GUT v9.6.0** | https://gut.readthedocs.io/
## 开发命令

| 操作 | 命令 |
|---|---|
| 运行项目 | `godot_run_project()` |
| 停止项目 | `godot_stop_project()` |
| 脚本诊断 | `godot_validate_script()` / `godot_detect_broken_scripts()` |
| 编辑器状态 | `godot_get_editor_state()` |
| 发现 GUT 测试 | `godot_mcp_list_project_tests(framework: "gut")` |
| 运行全部测试 | `godot_mcp_run_project_tests(framework: "gut")` |
| 运行单文件测试 | `godot_mcp_run_project_test(test_path: "res://test/...")` |
| 导出 | `godot_run_export(preset, outputPath)` |
| 健康审计 | `godot_audit_project_health()` |

无独立构建脚本、无包管理器、无 lint/format。暂未创建 `test/`、`scripts/`、`src/` 等目录。

## 文件修改规则

| 文件类型 | 修改方式 |
|---|---|
| `.gd`（GDScript） | **直接编辑**（`edit`/`write` 工具） |
| `.tscn` / `.tres` / `.res` / `.import` | **仅通过 MCP 编辑器工具**（`godot_create_node`, `godot_create_resource`, `godot_batch_scene_node_edits` 等） |
| `project.godot` | **仅通过 `godot_upsert_project_input_action` / `godot_set_editor_setting`** |
| `export_presets.cfg` | **仅通过 `godot_run_export` 或导出对话框** |

**理由**：引擎管理文件含 UID/缓存/依赖跟踪，直接编辑文本可能破坏引用完整性。

## 命名约定

**框架英文，游戏中文**：addons 内保持英文，仅游戏业务代码使用中文。

| 范围 | 规则 | 示例 |
|---|---|---|
| 场景节点 | 中文 | `玩家`, `敌人` |
| 函数/方法 | 中文 snake_case | `func 造成伤害(目标, 伤害值)` |
| 变量 | 中文 snake_case | `var 最大生命值 := 100` |
| 信号 | 中文，完成式 | `signal 生命值归零` |
| 文件/目录 | 中文 snake_case | `玩家.gd` |

- `class_name` 支持中文，需全局唯一

## 质量检查流程（交付前）

1. `godot_validate_script()` / `godot_detect_broken_scripts()` — 修复所有 error/warning
2. `godot_mcp_run_project_tests(framework: "gut")` — 确保测试通过
3. `godot_run_project()` — 观察运行行为
4. `godot_get_editor_logs()` / `godot_get_debug_output()` — 检查运行期错误
5. `godot_get_performance_metrics()` — 检查 FPS/内存
6. `godot_audit_project_health()` — 全面健康审计
