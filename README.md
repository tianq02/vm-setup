# vm setup

容器云快速部署脚本

## 为什么有这玩意？

这台gitea服务器套了EO，但免费版的EO不支持代理ssh的流量，为了让git能使用ssh连接到我的gitea，我用wstunnel代理ssh

这个仓库中放着示例ssh和git配置，如果使用了JB系列IDE远程开发，还能在git中用本地ssh密钥

> edit: 使用ssh -A xxx@xxx，结合本地的ssh-agent即可实现远程主机ssh连接git服务

## 怎么用？

1. 在随便哪一家云计算服务商开个容器
2. 下载解压运行（root）

```bash
cd /dev/shm
wget tianq02.top/setup.tar
tar -xf setup.tar
cd setup
bash setup.sh
```

## 有关openbayes

这傻逼玩意特爱清系统盘，每次启动都要跑一遍

## 有关git commit签名

见 https://www.meziantou.net/signing-commits-in-git-using-ssh-keys-on-windows.htm

```bash
git commit -S -m "commit with signature"
git verify-commit <sha256>
git log --show-signature -1
```