# 学园偶像大师 · 基础汉化贴图

本仓库维护图集、教程、培育总结和其他普通贴图。漫画请提交到[漫画仓库](https://github.com/chihya72/gkms_comic_data)。

| 资源 | 插件更新地址 | 安装位置 |
| --- | --- | --- |
| 基础贴图 | https://texture.gakumas.cn/api/gkms_texture_base | `texture2d`，保留 `image/comic` |
| 漫画 | https://texture.gakumas.cn/api/gkms_comic_data | `texture2d/image/comic` |

在 RC3 中分别填写两个地址即可检查版本。下载链接由接口返回，客户端无需连接 GitHub。旧版插件继续使用原来的 [1.0.17 更新接口](https://texture.gakumas.cn/api/gkms_texture_data)。

## 发布与同步

1. 将基础贴图 PNG 提交到 master 的 `atlas`、`image` 或 `others`。工作流 Release texture pack 更新版本并生成 `texture2d.zip`。打包时排除漫画。
2. 为避免旧版更新器覆盖现有漫画，基础包从 1.0.18 开始使用独立接口。过渡期间保持 `TEXTURE_BASE_STABLE` 未设置。GitHub 显示的 Latest 供旧版使用。
3. 本仓库的 [Sync texture releases to R2](https://github.com/chihya72/gkms_texture_data/actions/workflows/sync-r2.yml) 从两个仓库分别读取版本。基础包发布后会触发同步，另有每小时检查，可手动运行以立即同步漫画。版本未变时跳过上传。
4. 两种资源放在原 Cloudflare R2 存储桶的 `gkms_texture_data/` 和 `gkms_comic_data/`。每份归档按版本存放，上传完成后再更新各自的 `latest.json`。Cloudflare Worker 按上表的路径读取对应 JSON。两个仓库不需要共享密钥。

本地测试打包可用 PowerShell 7.4 或以上版本执行 `& (Join-Path $PWD '.github\Pack.ps1')`。输出文件须为新文件。
