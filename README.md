# APK 签名工具

将 `signapk.sh` 和整个 `tool/` 目录一起复制到 x86_64 Linux（含 WSL）上，保留执行权限。脚本直接使用 `tool/runtime/` 自带的 OpenJDK 21 运行环境。目标系统需要兼容的 glibc（2.34 或更高）、标准 C++ 运行库、zlib、Bash 和 GNU coreutils。

将配对的证书 `platform.x509.pem` 和私钥 `platform.pk8` 放在运行命令的当前目录，执行：

```bash
./signapk.sh Demo.apk
```

签名成功后，当前目录会生成 `Demo_signed.apk`。已有同名输出时会被替换。
