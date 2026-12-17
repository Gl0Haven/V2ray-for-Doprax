# V2ray for Doprax
Create By ifeng<br>
Web Site: https://www.hicairo.com <br>
Telegram: https://t.me/HiaiFeng <br>

# 简介：
本项目用于在 Doprax.com 免费服务上部署 V2ray ，采用的方案为 Nginx + WebSocket + VMess/VLess + TLS。速度与 Replit 相比较慢，但是官方宣传不限流量，服务启动后永不停机。

# 注意事项：
<p><b><li>请勿滥用，账号封禁风险自负。</li></b></p>
<p><b><li>部署完成如发现不能上网，请检查域名是否被墙，可使用 Cloudflare CDN 解决。</li></b></p>

# 部署：
<p>1、登录自己的 GitHub 账号后 Fork 该项目。</p>
<p>2、注册 <a href="https://www.doprax.com/signup/">Doprax.com</a> 账号登录后 Import 该项目。</p>
<p>详细使用方案请参考：https://www.hicairo.com/post/55.html</p>

# 使用方法：
<p>1、服务器端配置</p>
为每个部署单独生成随机 UUID（例如在本地运行 `python -c "import uuid; print(uuid.uuid4())"`）。将它作为运行时环境变量 `UUID` 通过部署平台的密钥设置注入。使用 Compose 时，须先在终端环境中设置该变量。不要把真实值写入 Dockerfile、示例、仓库或截图。

不再提供默认 UUID。缺失、格式错误或全零时，容器会拒绝启动。如果曾使用旧示例值，请先生成新值，更新部署环境并重新创建容器，再同步更新客户端；更新仓库本身不会轮换已部署的凭证。

<p>2、客户端配置</p>
客户端使用与本次部署相同的 UUID。`example.txt` 仅说明占位符，不包含可直接使用的凭证。

# 反馈与交流：
<p>在使用过程中，如果遇到问题，请使用Telegram与我联系。（ https://t.me/HiaiFeng ）</p>
<p>大家好，Doprax 非常关注用户使用体验。Hemen 先生及他的团队，为 Doprax 社区创建了 Discord 服务，如果您在使用过程中，遇到 Doprax 平台的相关问题或对平台有一些建议，请使用如下链接与官方联系。

Hello everyone! Doprax pays great attention to user experience. Mr. Hemen and his team have created a Discord service for the Doprax community. If you encounter any problems or have any suggestions related to the Doprax platform during use, please contact the official using the link below.

https://discord.gg/pFnGwTuXjk</p>
