#!/usr/bin/env bash
#
# Install the Omarchy shell plugins listed in omarchy/plugins at their pinned
# commits. A new plugin stays disabled until it is at its pin, so unreviewed
# code never runs. Disabling a plugin later is respected.

command -v omarchy-plugin-add >/dev/null 2>&1 || exit 0

list="$(dirname "$0")/plugins"
plugins_dir="$HOME/.config/omarchy/plugins"
status=0

# Read on fd 3 so the omarchy commands can't swallow the rest of the list
while read -r id url pin <&3; do
  case "$id" in "" | \#*) continue ;; esac
  dir="$plugins_dir/$id"

  if [ ! -d "$dir" ]; then
    echo "› omarchy plugin add $id"
    # Without --enable, --yes leaves the plugin disabled
    omarchy plugin add "$url" --yes

    if [ ! -d "$dir" ]; then
      echo "Could not install $id" >&2
      status=1
    elif ! git -C "$dir" reset --quiet --keep "$pin"; then
      echo "Could not check out $pin for $id; removing it" >&2
      omarchy plugin remove "$id" --yes
      status=1
    elif ! { omarchy-shell shell rescanPlugins >/dev/null && omarchy plugin enable "$id"; }; then
      echo "Installed $id; enable it with: omarchy plugin enable $id" >&2
      status=1
    fi
    continue
  fi

  current=$(git -C "$dir" rev-parse HEAD)
  [ "$current" = "$pin" ] && continue

  git -C "$dir" cat-file -e "$pin^{commit}" 2>/dev/null ||
    git -C "$dir" fetch --quiet origin

  if git -C "$dir" merge-base --is-ancestor "$current" "$pin" &&
    git -C "$dir" reset --quiet --keep "$pin"; then
    echo "› updated $id to ${pin:0:8}"
    omarchy-shell shell reloadPlugins >/dev/null
  else
    # Don't undo a manual `omarchy plugin update`; the pin just needs bumping
    echo "$id is at ${current:0:8}, not the pinned ${pin:0:8}; see omarchy/plugins"
  fi
done 3<"$list"

exit $status
