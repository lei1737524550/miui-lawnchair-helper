#!/data/data/com.termux/files/usr/bin/sh

rish -c '
echo "[1/4] 解除安装小米桌面..."
pm uninstall --user 0 com.miui.home
echo "[2/4] 睡眠 3 秒..."
sleep 1
echo "倒数 2 秒..."
sleep 1
echo "倒数 1 秒..."
sleep 1
echo "[3/4] 安装小米桌面..."
cmd package install-existing com.miui.home
echo "[4/4] 校验中..."
if pm list packages --user 0 | grep -qE "(^|:)com\.miui\.home([[:space:]]|$)" && cmd package query-activities --brief -a android.intent.action.MAIN -c android.intent.category.HOME 2>/dev/null | grep -q "com.miui.home"; then
  echo "校验成功：安装成功"
else
  echo "校验失败：未确认安装完成"
fi
'