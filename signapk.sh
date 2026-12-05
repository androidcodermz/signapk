#!/usr/bin/env bash
set -euo pipefail

if [[ $# != 1 ]]; then
    echo "用法：${0##*/} Demo.apk" >&2
    exit 1
fi

input=$1
filename=${input##*/}
script_path=$(realpath -- "${BASH_SOURCE[0]}")
root_dir=${script_path%/*}
tool_dir=$root_dir/tool
cert=$root_dir/keys/platform.x509.pem
key=$root_dir/keys/platform.pk8
output_dir=$root_dir/out
output=$output_dir/${filename%.apk}_signed.apk
for file in "$input" "$cert" "$key"; do
    if [[ ! -f $file || ! -r $file ]]; then
        printf '文件不存在或不可读：%s\n' "$file" >&2
        exit 1
    fi
done

mkdir -p -- "$output_dir"
temp_output=$(mktemp -- "$output_dir/.signapk.XXXXXXXX")
trap 'rm -f -- "$temp_output"' EXIT
trap 'exit 1' HUP INT TERM

LC_ALL=C.UTF-8 "$tool_dir/runtime/bin/java" -Djava.library.path="$tool_dir/lib64" -jar "$tool_dir/signapk.jar" \
    "$cert" "$key" "$input" "$temp_output"
mv -fT -- "$temp_output" "$output"
printf '已签名：%s\n' "$output"
