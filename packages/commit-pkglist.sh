#!/bin/sh
# Run by pkglist.hook (as the user, via runuser). Commits the package lists if
# they changed, then tries to push. If the push fails, the commit goes out on
# your next manual push.
cd "$(dirname "$0")" || exit 0
git diff --quiet -- pkglist.txt pkglist-aur.txt && exit 0
git commit -qm "Update package lists" -- pkglist.txt pkglist-aur.txt || exit 0

# Pushes through the gh login. This only works while you're logged in, because
# the token lives in your session keyring.
export DBUS_SESSION_BUS_ADDRESS="unix:path=/run/user/$(id -u)/bus"
timeout 30 git -c credential.helper= -c credential.helper='!gh auth git-credential' \
  push -q https://github.com/psudocoderr/dotfiles.git HEAD:main \
  || echo "pkglist: committed, push failed (run git push later)"
exit 0
