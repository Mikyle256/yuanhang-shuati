# 远航刷题 · 免费公网部署（Render）

目标网址：**https://yuanhang-shuati.onrender.com**  
费用：0 元  
部署方式：GitHub 仓库 + Render Blueprint（`render.yaml`）

---

## 先说清楚免费版的限制

Render 免费 Web Service 有三个限制：

1. **15 分钟没人访问会休眠**，下次打开要等 30–60 秒。
2. **没有持久磁盘**：重新部署、平台重启或休眠后重新拉起，`data/yuanhang.db` 可能丢失，账号/题库会回到空库。
3. **封禁出站 SMTP 端口 25 / 465 / 587**：QQ 邮箱验证码默认发不出去。`render.yaml` 已设置 `EMAIL_DEV_MODE=1`，验证码会直接返回给页面并自动填入，任何知道网址的人都能用任意邮箱注册；只适合小范围演示，正式站请改回 `0` 并配置支持 2525 端口的邮箱服务。

所以这个地址适合**先给同学看页面、试用流程**，不适合直接作为长期正式站。  
要长期保存数据，需要换成有持久磁盘的 VPS（例如 Oracle 永久免费服务器）或给 Render 加付费磁盘。

---

## 部署步骤

### 1. 建 GitHub 仓库

1. 登录 GitHub，点右上角 **+ → New repository**。
2. 仓库名填：`yuanhang-shuati`。
3. 选 Public 或 Private 都可以，点 **Create repository**。

### 2. 上传文件

把本文件夹里的这些文件/文件夹上传到仓库根目录：

```
index.html
server.mjs
package.json
render.yaml
README.md
LICENSE
.gitignore
```

**不要上传**：

```
data/       ← 里面有你的账号、题库和 SMTP 授权码
shots/      ← 测试截图
*.log       ← 日志
```

如果 GitHub 网页上传不方便，把 `yuanhang-shuati-free.zip` 解压后，把里面的文件拖进去。

### 3. 在 Render 创建服务

1. 打开 https://render.com ，用 GitHub 账号登录。
2. 点 **New + → Blueprint**。
3. 选择刚才的 `yuanhang-shuati` 仓库，Render 会自动读取 `render.yaml`。
4. 服务名保持 `yuanhang-shuati`，Plan 选 **Free**。
5. 点 **Apply / Deploy**，等 2–5 分钟。

### 4. 验证

部署完成后先打开：

```
https://yuanhang-shuati.onrender.com/api/health
```

看到类似下面的内容，说明后端正常：

```json
{"ok":true,"app":"yuanhang-review","version":"2.1.0","users":0,"needsSetup":true}
```

再打开：

```
https://yuanhang-shuati.onrender.com
```

第一个注册的账号会自动成为管理员。

---

## 邮箱验证码发不出去怎么办

Render 免费版不能连 QQ 邮箱的 465/587 端口。当前 `render.yaml` 用 `EMAIL_DEV_MODE=1` 绕过：注册时验证码会直接显示在页面上并自动填入。正式使用时：

1. **先改回真实邮箱**：把 Render 环境变量 `EMAIL_DEV_MODE` 改为 `0`，换支持 2525 端口的 SMTP 服务（例如 SMTP2GO 免费版），在「我的 → 邮箱验证」里配置。
2. **或换 VPS**：Oracle Cloud 永久免费服务器不封这些端口，数据也能持久保存。

---

## 以后要正式长期使用

推荐顺序：

1. **Oracle Cloud Always Free**：0 元、1GB 内存、30GB 磁盘、数据持久；需要信用卡验证，注册稍麻烦。
2. **Render Starter + 1GB 磁盘**：约 $7/月，最省心。
3. **国内云服务器 + 域名**：访问最稳，但需要备案和每年费用。

当前免费 Render 方案只建议用来演示，不建议把唯一一份题库放上去。