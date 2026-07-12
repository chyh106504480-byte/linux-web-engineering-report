# Linux Web 工程实践

本目录是“软件开发工具实践”课程的完整源码包。`index.html` 是正式静态网页实验报告，`style.css` 为响应式样式，`assets/` 保存实验截图，`scripts/` 提供部署与验证脚本，`docs/` 保存实验映射、答辩讲稿和最终截图清单。

## 本地查看

直接用浏览器打开 `index.html`，或在本目录运行：

```bash
python3 -m http.server 8080
```

访问 `http://localhost:8080`。

## 部署到 Ubuntu Server

```bash
chmod +x scripts/*.sh
./scripts/deploy.sh henry@192.168.64.2
./scripts/verify.sh 192.168.64.2
```

部署脚本会把文件先上传到 `/tmp/linux-web-lab`，再以管理员权限发布到 `/var/www/html`，检查 Nginx 配置并重新加载服务。

## 提交建议

提交静态网页报告、整个源码目录的压缩包和答辩 PPT。Word 文档仅作为写作备份，不是任务书要求的正式实验报告。
