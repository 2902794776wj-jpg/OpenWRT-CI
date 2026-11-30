#!/bin/bash
# 私有扩展脚本，由 Scripts/Packages.sh 末尾自动 source 调用
# 放在这里而不是直接改 Packages.sh，是为了让 fork 与上游 main 永远能无冲突合并
# 执行时机：feeds update -a / install -a 之后，生成 .config 与 make defconfig 之前

# 应用过滤 OAF（luci-app-oaf + appfilter + kmod-oaf 三件套）
# 第1参数：克隆到 package/OpenAppFilter；第5参数：先删掉 feeds 里可能存在的同名旧包
UPDATE_PACKAGE "open-app-filter" "destan19/OpenAppFilter" "master" "" "luci-app-oaf oaf open-app-filter appfilter"
