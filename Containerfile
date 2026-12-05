FROM quay.io/fedora/fedora-kinoite:latest

LABEL org.opencontainers.image.description "Cloudvard's Locally Atomic OS"
LABEL org.opencontainers.image.url "https://github.com/cloudvard/locally"
LABEL org.opencontainers.image.vendor "Cloudvard"
LABEL org.opencontainers.image.authors "Cloudvard"
LABEL org.opencontainers.image.title "Locally Atomic OS"

ADD ./usr/ /usr/

RUN --mount=type=bind,source=repos,target=/etc/yum.repos.d \
    --mount=type=cache,destination=/var/cache/libdnf5 \
    --mount=type=cache,destination=/var/lib/dnf5 \
    --mount=type=tmpfs,destination=/var/log \
    --mount=type=tmpfs,target=/run \
    --mount=type=tmpfs,target=/tmp \
    <<EOF
set -euox pipefail

dnf5 remove -y firefox firefox-langpacks toolbox

dnf5 install -y fish neovim aria2 lshw net-tools zstd fzf bat fd-find distrobox go htop ntsync-autoload fuse fuse3 fuse-libs

dnf5 install -y code jetbrains-mono-fonts

EOF

RUN systemctl preset-all && \
    systemctl --global preset-all

RUN bootc container lint
