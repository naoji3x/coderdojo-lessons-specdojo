#!/usr/bin/env bash
set -euo pipefail

# Docker creates named volume mount points as root when the image lacks them. Hand the mount
# points and their parents back to the container user before git config and agent installers write into them.
# Parents are chowned non-recursively, and mount points are chowned recursively.
for parent in \
  "${HOME}/.local" \
  "${HOME}/.local/share" \
  "${HOME}/.config"; do
  if [ -d "$parent" ]; then
    sudo chown "$(id -u):$(id -g)" "$parent"
  fi
done

for dir in \
  "${HOME}/.config/git" \
  "${HOME}/.claude" \
  "${HOME}/.codex" \
  "${HOME}/.config/gh" \
  "${HOME}/.config/opencode" \
  "${HOME}/.local/share/opencode" \
  "${HOME}/.config/antigravity" \
  "${HOME}/.gemini"; do
  if [ -d "$dir" ]; then
    sudo chown -R "$(id -u):$(id -g)" "$dir"
  fi
done

# Some installers place binaries under ~/.local/bin. Ensure the directory exists and is on PATH.
mkdir -p "${HOME}/.local/bin"
export PATH="${HOME}/.local/bin:${PATH}"

# Include the host ~/.gitconfig copied by Dev Containers at the top of the volume-backed global
# config, so identity and other host settings take effect while container-specific settings written
# below still win. A missing include file is ignored by git.
HOST_GIT_CONFIG="${HOME}/.gitconfig"
GIT_CONFIG_FILE="${GIT_CONFIG_GLOBAL:-}"
if [ -n "$GIT_CONFIG_FILE" ] && [ "$GIT_CONFIG_FILE" != "$HOST_GIT_CONFIG" ]; then
  touch "$GIT_CONFIG_FILE"
  include_paths="$(git config --file "$GIT_CONFIG_FILE" --get-all include.path || true)"
  if ! printf '%s\n' "$include_paths" | grep -qxF "$HOST_GIT_CONFIG"; then
    tmp="$(mktemp "${GIT_CONFIG_FILE}.XXXXXX")"
    { printf '[include]\n\tpath = %s\n' "$HOST_GIT_CONFIG"; cat "$GIT_CONFIG_FILE"; } >"$tmp"
    chmod 600 "$tmp"
    mv "$tmp" "$GIT_CONFIG_FILE"
  fi
fi

WORKSPACE_DIR="$(git rev-parse --show-toplevel 2>/dev/null || pwd)"
WORKSPACE_PARENT="$(dirname "$WORKSPACE_DIR")"
SAFE_DIRECTORY_SCOPE="${WORKSPACE_PARENT}/*"

# Trust repositories and worktrees under the mounted workspace parent. Keep entries unique to avoid
# unbounded growth across rebuilds.
SAFE_DIRS="$(git config --global --get-all safe.directory 2>/dev/null || true)"
if [ -n "$SAFE_DIRS" ]; then
  git config --global --unset-all safe.directory || true
  while IFS= read -r dir; do
    [ -n "$dir" ] || continue
    git config --global --add safe.directory "$dir"
  done < <(printf '%s\n%s\n%s\n' "$SAFE_DIRS" "$WORKSPACE_DIR" "$SAFE_DIRECTORY_SCOPE" | awk '!seen[$0]++')
else
  git config --global --add safe.directory "$WORKSPACE_DIR"
  git config --global --add safe.directory "$SAFE_DIRECTORY_SCOPE"
fi

git config --global core.quotepath false
git config --global core.autocrlf input

# Workspace volumes and dependencies.
# devcontainer.json puts the exec worktrees (worktree_base, including the sync branch worktrees
# under .sync/) and node_modules on named volumes, because the shared folder is slow. Docker
# creates their mount points as root, so hand only the mount points (not their contents) to the
# container user. WORKTREE_DIR is the target of the worktree volume in devcontainer.json; edit both
# together when worktree_base is changed. It is empty when worktree_base is not on a volume.
WORKTREE_DIR="/workspaces/coderdojo-lessons-workspace/coderdojo-lessons-specdojo-worktrees"
for dir in ${WORKTREE_DIR:+"$WORKTREE_DIR"} "${WORKSPACE_DIR}/node_modules"; do
  sudo mkdir -p "$dir"
  sudo chown "$(id -u):$(id -g)" "$dir"
done

# The worktrees on the volume are invisible from the host, which shares .git. Keep a git gc run on
# the host from pruning their registrations.
if git -C "$WORKSPACE_DIR" rev-parse --git-dir >/dev/null 2>&1; then
  git -C "$WORKSPACE_DIR" config --local gc.worktreePruneExpire never
fi

sudo npm install --global \
  typescript@6.0.3 \
  typescript-language-server@6.0.1 \
  yaml-language-server@1.24.0 \
  bash-language-server@5.8.1

MARKSMAN_VERSION="2026-02-08"
case "$(dpkg --print-architecture)" in
  amd64)
    MARKSMAN_ARCH="x64"
    MARKSMAN_SHA256="be5098e8213219269c47fc0d916a66fa31ce0602ec967475c722260aabf26087"
    ;;
  arm64)
    MARKSMAN_ARCH="arm64"
    MARKSMAN_SHA256="db8e124527f7f8048e3e6c91821b9c52ef173d92c01e47d221bf1337afd962fb"
    ;;
  *)
    echo "Unsupported architecture for Marksman: $(dpkg --print-architecture)" >&2
    exit 1
    ;;
esac
curl -fsSL --retry 3 \
  "https://github.com/artempyanykh/marksman/releases/download/$MARKSMAN_VERSION/marksman-linux-$MARKSMAN_ARCH" \
  -o /tmp/marksman
echo "$MARKSMAN_SHA256  /tmp/marksman" | sha256sum -c -
sudo install -m 0755 /tmp/marksman /usr/local/bin/marksman
rm -f /tmp/marksman

# Keep dotfiles authoritative: install the bundled defaults only when no supported init file exists.
if [ ! -f "$HOME/.emacs" ] && \
   [ ! -f "$HOME/.emacs.el" ] && \
   [ ! -f "$HOME/.emacs.d/init.el" ] && \
   [ ! -f "$HOME/.config/emacs/init.el" ]; then
  if [ -d "$HOME/.emacs.d" ]; then
    EMACS_INIT="$HOME/.emacs.d/init.el"
  else
    EMACS_INIT="$HOME/.config/emacs/init.el"
  fi
  mkdir -p "$(dirname "$EMACS_INIT")"
  cp .devcontainer/emacs/init.el "$EMACS_INIT"
  echo "Installed Emacs init: $EMACS_INIT"
fi

# Keep dotfiles authoritative: install the bundled defaults only when Vim has no user config.
if [ ! -f "$HOME/.vimrc" ] && [ ! -f "$HOME/.vim/vimrc" ]; then
  cp .devcontainer/vim/vimrc "$HOME/.vimrc"
  echo "Installed Vim config: $HOME/.vimrc"
fi

if ! curl -fsSL https://claude.ai/install.sh | bash; then
  echo "Warning: Claude Code installer failed."
fi

if dpkg-query -W -f='${Status}' bubblewrap 2>/dev/null | grep -qx 'install ok installed'; then
  if ! sudo apt-get remove -y bubblewrap; then
    echo "Warning: Failed to remove system bubblewrap; Codex sandbox may not start." >&2
  fi
fi

if ! curl -fsSL https://chatgpt.com/codex/install.sh | CODEX_NON_INTERACTIVE=1 sh; then
  echo "Warning: Codex installer failed; falling back to npm."
  sudo npm install -g @openai/codex@latest
fi

sudo npm install -g opencode-ai@latest

if ! curl -fsSL https://antigravity.google/cli/install.sh | bash; then
  echo "Warning: Antigravity CLI installer failed."
fi

# Install the dependencies into an empty node_modules volume (the first creation, or after the
# volume was removed). A rebuild keeps the volume, so run npm ci by hand to update dependencies.
if [ -f "${WORKSPACE_DIR}/package-lock.json" ]; then
  if [ ! -f "${WORKSPACE_DIR}/node_modules/.package-lock.json" ]; then
    (cd "$WORKSPACE_DIR" && npm ci --no-audit --no-fund)
  fi
elif [ -f "${WORKSPACE_DIR}/package.json" ]; then
  (cd "$WORKSPACE_DIR" && npm install --no-audit --no-fund)
fi

# 投影スライドの kata を Slidev で表示・書き出し（tools/preview-lsd.sh）するときに使う
# Chromium を入れる。版をそろえるため、プロジェクトの playwright を使う。
# Chromium 本体は ~/.cache/ms-playwright（コンテナ内）に置かれる。node_modules の volume は
# 作り直しても残るため、npm ci が流れないと playwright-chromium の install スクリプトが
# 走らず、作り直したコンテナに本体が入らない。そのため明示して入れる
# （入っていれば何もしない）。システムのライブラリは root で、本体は node で入れる。
sudo ./node_modules/.bin/playwright install-deps chromium
./node_modules/.bin/playwright install chromium
