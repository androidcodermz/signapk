# APK 签名工具

将待签名的 `Demo.apk` 放在 `signapk.sh` 所在的主目录，在该目录运行：

```bash
./signapk.sh Demo.apk
```

签名成功后生成 `out/Demo_signed.apk`。脚本会自动创建 `out/`，并在签名成功后替换已有的同名输出。

证书和私钥分别从 `keys/platform.x509.pem` 和 `keys/platform.pk8` 读取。仓库附带的是测试密钥。使用自己的签名时，在本地将两者一起替换，并避免将生产私钥提交到 Git。

迁移到另一台机器时，复制整个目录并保留执行权限。脚本使用 `tool/runtime/` 自带的 OpenJDK 21，适用于 x86_64 Linux（含 WSL），需要 glibc 2.34 或更高版本、标准 C++ 运行库、zlib、Bash 和 GNU coreutils。项目许可证位于 [licenses/LICENSE](licenses/LICENSE)。
