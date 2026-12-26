# 学园偶像大师 · 基础汉化贴图

基础包收录图集、教程、培育总结和其他普通贴图。漫画已迁至[可选漫画仓库](https://github.com/chihya72/gkms_comic_data)，由独立资源包维护。

- [最新正式版](https://github.com/chihya72/gkms_texture_data/releases/latest)供现有插件使用。
- [基础包分包预览](https://github.com/chihya72/gkms_texture_data/releases/tag/1.0.18)仅供适配。旧插件更新会整体替换贴图目录，请继续使用正式版。
- 基础包文件名为 `texture2d.zip`，包内包含 `texture2d/texture_version.txt` 以及 `atlas`、`image`、`others` 下的 PNG。打包脚本排除 `image/comic`。

## 同步与发布

向 master 提交普通贴图后，Actions 独立递增版本、生成压缩包和 SHA256SUMS。仅修改说明不会触发发布。可使用 PowerShell 7.4 或更高版本执行 `& (Join-Path $PWD '.github\Pack.ps1')` 进行本地打包，输出路径不能已存在。

过渡期默认只发布 GitHub 预发布包，不切换 Latest，不同步正式 R2。待客户端已支持独立路径、完成旧漫画迁移并确认切换后，再将 Actions 仓库变量 `TEXTURE_BASE_STABLE` 设为 `true`。下一次贴图变更会恢复正式发布并先同步 R2。如需在没有图片变化时切换，请递增 `texture_version.txt` 至未发布的新版本后提交。同一版本不要覆盖旧资产。
