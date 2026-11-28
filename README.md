[![License](https://img.shields.io/badge/License-GPL%20v2-blue.svg)](https://gitlab.xfce.org/apps/ristretto/-/blob/master/COPYING)

# ristretto

## 定制修改

基于官方 Ristretto 0.13.3，针对只看图的使用习惯修改：

- 普通滚轮在图片区域上下滚动，不再切换图片。
- Shift + 滚轮横向滚动；Ctrl + 滚轮缩放；左键拖动平移。
- 手动放大的上限为 175%，不再受窗口大小和图片尺寸影响。
- 鼠标后退侧键（按钮 8）切到上一张，前进侧键（按钮 9）切到下一张。
- 移除幻灯片放映逻辑、播放/暂停按钮及图标、菜单入口、偏好设置页和 `-s` / `--slideshow` 参数。

图片小于窗口时，对应方向无需滚动。侧键使用标准鼠标按钮编号 8 和 9。
相对官方 0.13.3 发行包（包含生成文件）的完整差异见 `patches/custom-input-and-no-slideshow.patch`。

### Debian 13 编译

```sh
sudo apt install build-essential pkg-config gettext autoconf automake libtool xfce4-dev-tools libgtk-3-dev libxfce4ui-2-dev libxfce4util-dev libxfconf-0-dev libexif-dev libmagic-dev
./autogen.sh --prefix=/usr
make -C src -j4
```

生成的程序是 `src/ristretto`。本机已经安装了 Ristretto 的运行依赖、图标和翻译文件，可以将程序作为独立定制版安装：

```sh
./install-local.sh
```

安装脚本同时安装应用图标和 KDE 启动器，并刷新桌面缓存；应用菜单名称为“Ristretto（定制版）”。也可用 `./install-local.sh /path/to/compiled/ristretto` 指定已编译的程序。

该方式不覆盖系统的 `/usr/bin/ristretto`。建议使用不含空格的源码路径。

### 验证

已在 Debian 13 amd64 编译运行，并在 Xvfb 窗口中验证：普通滚轮纵向滚动且不切图（包括滚动到边缘）、Shift 横向滚动、Ctrl 缩放、按钮 8/9 双向切图。已检查工具栏、菜单和偏好设置，确认幻灯片入口及播放图标消失。验证使用了三张 2400×2400 SVG 测试图片。另用实际 GTK 图片控件验证了大尺寸 SVG 能达到 175%，更高的手动缩放请求及 Ctrl + 滚轮停在 175%，并能正常缩小。

### 上游来源

- 发行包：https://archive.xfce.org/src/apps/ristretto/0.13/ristretto-0.13.3.tar.bz2
- 发行包 SHA-256：`5b9172ef704ae192a5338df6bee4e91a59edc65618c375bb4433ffb38e2126cb`
- 原始许可证与版权说明保留于 `COPYING`、`AUTHORS` 和源码中。

----

Ristretto is an image viewer for the [Xfce](https://www.xfce.org/) desktop environment.

The Ristretto Image Viewer is an application that can be used to view
and scroll through images, open images with
other applications like an image-editor or configure an image as the
desktop wallpaper.

----

### Homepage

[Ristretto documentation](https://docs.xfce.org/apps/ristretto/start)

### Changelog

See [NEWS](https://gitlab.xfce.org/apps/ristretto/-/blob/master/NEWS) for details on changes and fixes made in the current release.

### Source Code Repository

[Ristretto source code](https://gitlab.xfce.org/apps/ristretto)

### Download a Release Tarball

[Ristretto archive](https://archive.xfce.org/src/apps/ristretto)
    or
[Ristretto tags](https://gitlab.xfce.org/apps/ristretto/-/tags)

### Installation

From source code repository:

    % cd ristretto
    % ./autogen.sh
    % make
    % make install

From release tarball:

    % tar xf ristretto-<version>.tar.bz2
    % cd ristretto-<version>
    % ./configure
    % make
    % make install

From [Flathub](https://flathub.org/apps/details/org.xfce.ristretto):

    % flatpak install flathub org.xfce.ristretto

### Reporting Bugs

Visit the [reporting bugs](https://docs.xfce.org/apps/ristretto/bugs) page to view currently open bug reports and instructions on reporting new bugs or submitting bugfixes.
