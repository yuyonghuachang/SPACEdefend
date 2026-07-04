---
name: git
description: Execute common git operations: status, log, diff, add, commit, push, pull, branch, checkout, merge, stash, and more.
---

# Git 操作技能

执行常见的 Git 版本控制操作。使用 `bash` 工具运行 git 命令。

## 用法

调用时传入 `arguments` 参数，格式为：

```
<子命令> [额外参数]
```

示例：
- `status` — `git status`
- `log --oneline -10` — 显示最近 10 条提交
- `diff --cached` — 查看已暂存的改动
- `add . && git commit -m "消息"` — 暂存并提交

## 子命令速查

| 子命令 | 等价命令 | 说明 |
|---|---|---|
| `status` / `st` | `git status` | 查看工作区状态 |
| `log [参数]` | `git log [参数]` | 查看提交历史 |
| `diff [参数]` | `git diff [参数]` | 查看改动 |
| `add <文件>` | `git add <文件>` | 暂存文件 |
| `commit -m "<消息>"` | `git commit -m "<消息>"` | 提交暂存 |
| `push [远程] [分支]` | `git push [远程] [分支]` | 推送提交 |
| `pull [远程] [分支]` | `git pull [远程] [分支]` | 拉取更新 |
| `fetch [远程]` | `git fetch [远程]` | 获取远程更新 |
| `branch [参数]` | `git branch [参数]` | 分支管理 |
| `checkout <分支>` | `git checkout <分支>` | 切换分支 |
| `checkout -b <分支>` | `git checkout -b <分支>` | 创建并切换 |
| `merge <分支>` | `git merge <分支>` | 合并分支 |
| `stash [参数]` | `git stash [参数]` | 暂存/恢复工作进度 |
| `tag [参数]` | `git tag [参数]` | 标签管理 |
| `reset [参数]` | `git reset [参数]` | 重置 HEAD |
| `remote [参数]` | `git remote [参数]` | 远程仓库管理 |

## 安全注意事项

- `git push` / `git push --force` 等操作会修改远程仓库 — 执行前确认
- `git reset --hard` 会丢弃未提交的改动 — 谨慎使用
- 在仓库根目录下执行命令，必要时先 `cd` 到正确路径
