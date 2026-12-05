#!/usr/bin/env bash
set -euo pipefail

if [[ $# != 1 ]]; then
    echo "用法：${0##*/} Demo.apk" >&2
    exit 1
fi

input=$1
filename=${input##*/}
output=${filename%.apk}_signed.apk
for file in "$input" ./platform.x509.pem ./platform.pk8; do
    if [[ ! -f $file || ! -r $file ]]; then
        printf '文件不存在或不可读：%s\n' "$file" >&2
        exit 1
    fi
done

script_path=$(realpath -- "${BASH_SOURCE[0]}")
tool_dir=${script_path%/*}/tool
temp_output=$(mktemp ./.signapk.XXXXXXXX)
trap 'rm -f -- "$temp_output"' EXIT
trap 'exit 1' HUP INT TERM

LC_ALL=C.UTF-8 "$tool_dir/runtime/bin/java" -Djava.library.path="$tool_dir/lib64" -jar "$tool_dir/signapk.jar" \
    ./platform.x509.pem ./platform.pk8 "$input" "$temp_output"
mv -fT -- "$temp_output" "$output"
printf '已签名：%s\n' "$output"
