# 发布检查清单

每次给标注员发新版本前，按下面步骤检查。

## 编译

- 使用 Blender 5.0.1 自带 Python 编译核心 `.pyc`。
- zip 内只保留薄入口、`.pyc` 核心和必要清单文件。
- 不把完整源码放入交付 zip。

## 测试

- 在 Blender `--factory-startup` 干净环境注册/注销插件。
- AIGC 展馆标注工具：测试新增结构、绑定对象、计算面积、导出 JSON。
- 3D 资产标注工具：测试标注对象、同步自动值、导出 JSON。
- 平面图生成器：测试生成 SVG/CSV，若环境有 matplotlib 再测试 PNG。

## 文档

- 更新 `CHANGELOG.md`。
- 更新 `RELEASES.json` 中的文件大小和 SHA256。
- 确认 `README.md` 中的下载链接和版本号正确。

## GitHub

- 提交 commit。
- 推送到私有仓库。
- 如需给标注员下载，建议用 GitHub Release 附件或直接提供 `dist/` 中的 zip。
