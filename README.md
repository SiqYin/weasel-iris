# 小鸢吴语输入法 Windows 版（Iris Shanghainese Keyboard for Windows）

基于 [中州韻輸入法引擎／Rime](https://github.com/rime) 与 [【小狼毫】Weasel](https://github.com/rime/weasel)（GPL-3.0）深度定制的独立 Windows 发行版，
与 [小鸢吴语输入法Android版（fcitx5-iris）](https://github.com/SiqYin/fcitx5-iris)、
[小鸢吴语输入法Apple版（hamster-iris）](https://github.com/SiqYin/hamster-iris) 三端同源、同数据。

- 方案数据与 Android 版 v1.2.3 / Apple 版 v0.2.3 逐字节一致：吴语·苏沪混合腔（`wugniu_suwu`，默认）与 吴语拼音文（`wugniu_lumozy`），
  含全量搜狗共享词表（104 万词条，CI 预编译）、`opencc/`（含雪萤汉字表）、`lua/lumozy.lua` 全读音展开与 `wugniu_suwu.gram` 语法模型
- 词库随安装包**预编译**（`data\build`，与安装包内 `rime.dll` 同版本 librime 构建），安装后免手动部署、秒级可用
- 普通话反查按 `q`，笔画反查按 `x`；方案菜单按 <kbd>Ctrl+`</kbd> 或 <kbd>F4</kbd>
- 与官方小狼毫完全共存：独立 COM/TSF GUID、命名管道、注册表（`Software\SiqYin\IrisWu`）、用户目录（`%AppData%\IrisWu`），
  不触碰 `%AppData%\Rime` 与官方小狼毫的任何数据
- 安装包已用 Authenticode 证书签名（CN=SiqYin），全部 DLL/EXE/安装器均带 SHA-256 时间戳签名
- 安装器内置简/繁/英/日四语界面；卸载干净无残留

## 安装

1. 从 [Releases](https://github.com/SiqYin/weasel-iris/releases) 下载 `IrisWu-Windows-0.1.0-setup.exe`；
2. 运行安装（如遇 SmartScreen「未知发布者」提示，选「仍要运行」——安装包已签名，该提示源于自签证书）；
3. 在系统设置的「语言和区域 → 输入法」中添加「小鸢吴语」即可输入。

## 使用与定制

- 用户词库与配置位于 `%AppData%\IrisWu`（开始菜单 » 小鸢吴语输入法 可打开「用户文件夹」）
- 修改词库或配置后须「重新部署」方可生效；定製 Rime 的方法請參考 Wiki [《定製指南》](https://github.com/rime/home/wiki/CustomizationGuide)

## 开发与构建

- 与上游 `rime/weasel` 保持同步；本地差异集中在：全量品牌隔离（IrisWu）、签名 CI（`.github/workflows/ci.yml`）、
  吴语方案数据预编译（`scripts/build-iris-data.ps1`，数据源为 [SiqYin/fcitx5-iris](https://github.com/SiqYin/fcitx5-iris) 指定 tag）
- 构建命令与上游一致：`build.bat`（Boost、librime、TSF/DLL、NSIS 安装器）；CI 全流程见 Actions

## 致谢

### 輸入方案設計：

* [吴语学堂](https://www.wugniu.com/)、予安（蘇州吳語拼音方案原版）、雪心居士 / Shin Zoqchiuq（schema）
* 雪螢SiqYin（小鸢定制、搜狗词表整理、雪萤汉字表）

### 程序設計（小狼毫）：

* [佛振](https://github.com/lotem)、[鄒旭](https://github.com/zouxu09)、[Xiangyan Sun](https://github.com/wishstudio)、[Prcuvu](https://github.com/Prcuvu)、[nameoverflow](https://github.com/nameoverflow)、[fxliang](https://github.com/fxliang)、[Azuk 443](https://github.com/determ1ne) 等更多[代碼貢獻者](https://github.com/rime/weasel/graphs/contributors)

### 本品引用了以下開源軟件：

* [Boost C++ Libraries](http://www.boost.org/) (Boost Software License)
* [curl](https://curl.haxx.se/) (MIT/X derivate license)
* [google-glog](https://github.com/google/glog) (BSD 3-Clause License)
* [LevelDB](https://github.com/google/leveldb) (BSD 3-Clause License)
* [librime](https://github.com/rime/librime) (BSD 3-Clause License)
* [marisa-trie](https://github.com/s-yata/marisa-trie) (BSD 2-Clause License, LGPL 2.1)
* [OpenCC / 開放中文轉換](https://github.com/BYVoid/OpenCC) (Apache License 2.0)
* [plum](https://github.com/rime/plum) (GNU Lesser General Public License v3.0)
* [yaml-cpp](https://github.com/jbeder/yaml-cpp) (MIT License)
* [7-Zip](https://www.7-zip.org) (GNU LGPLv2.1+ with unRAR restriction)

問題與反饋
----------

小鸢吴语输入法的问题请到 <https://github.com/SiqYin/weasel-iris/issues> 反饋；
Rime 引擎本身的問題請到 <https://github.com/rime/weasel/issues> 或 <https://github.com/rime/home/issues>。

授權條款：GPLv3（继承自 rime/weasel）
