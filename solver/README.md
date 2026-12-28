# 求解器数据

安卓、iOS 和 DMM 共用 [求解器更新接口](https://texture.gakumas.cn/api/gkms_solver_data)。只发布数据和策略文件，独立于基础贴图、漫画以及插件版本。

1. 在 DMM 工程用 `utils\build_solver_pack.py` 生成整包，运行回放和更新测试。使用递增的整数 `revision`。切换 Master 版本时指定 `--from-master`。
2. 将生成的 `solver-v1.json` 放到本目录并提交到现有 master 分支。附件名中的 v1 是格式号。每次更新都沿用此文件名。
3. 「Sync solver data to R2」会把文件上传到 `gkms_solver_data/v<revision>/solver-v1.json`，核对公开下载内容后才更新 [latest.json](https://cf.gakumas.cn/gkms_solver_data/latest.json)。Cloudflare Worker 读取清单返回给三端。需要重试时可手动运行同一工作流。
4. 回滚时用更高的版本号重新生成之前验证通过的内容。已下载的包在下次启动启用，客户端也可恢复内置。

此目录不放任何游戏帐号、对局日志、发布凭据或插件二进制。
