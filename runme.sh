#!/bin/bash

if [ "$1" = "--prepare-env" ]; then
  DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" >/dev/null 2>&1 && pwd )"
  mkdir -p ~/Scripts

  echo "Copying the script to $HOME/Scripts"
  cp -rf "$DIR/runme.sh"  ~/Scripts/jetbrains-reset.sh
  chmod +x ~/Scripts/jetbrains-reset.sh

  echo
  echo "Copying com.jetbrains.reset.plist to $HOME/Library/LaunchAgents"
  cp -rf "$DIR/com.jetbrains.reset.plist" ~/Library/LaunchAgents

  echo
  echo "Loading job into launchctl"
  launchctl load ~/Library/LaunchAgents/com.jetbrains.reset.plist

  echo
  echo "That's it, enjoy ;)"
  exit 0
fi

if [ "$1" = "--launch-agent" ]; then
  PROCESS=(idea webstorm datagrip phpstorm clion pycharm goland rubymine rider rustrover)
  COMMAND_PRE=("${PROCESS[@]/#/MacOS/}")

  # Kill all Intellij applications (only if any are running)
  pids=$(ps aux | egrep "$(IFS=$'|'; echo "${COMMAND_PRE[*]}")" | awk '{print $2}')
  if [[ -n "$pids" ]]; then
    kill -9 $pids 2>/dev/null || true
  fi
fi

# Reset Intellij evaluation
# Use nullglob so unmatched globs don't get passed as literal paths
shopt -s nullglob 2>/dev/null || true

for product in IntelliJIdea WebStorm DataGrip PhpStorm CLion PyCharm GoLand RubyMine Rider RustRover; do
  for dir in ~/Library/Application\ Support/JetBrains/${product}*; do
    if [[ -d "$dir" ]]; then
      echo "Resetting trial period for $product ($dir)"
      # Remove evaluation key files
      rm -f "$dir"/eval/*.key 2>/dev/null
      rm -f "$dir"/*.key "$dir"/*.license "$dir"/*.token 2>/dev/null
      # Remove evlsprt properties in options.xml only if file exists
      if [[ -f "$dir/options/other.xml" ]]; then
        sed -i '' '/evlsprt/d' "$dir/options/other.xml"
      fi
      echo
    fi
  done
done

echo "removing additional plist files..."
rm -f ~/Library/Preferences/com.apple.java.util.prefs.plist
rm -f ~/Library/Preferences/com.jetbrains.*.plist
rm -f ~/Library/Preferences/jetbrains.*.*.plist

for f in ~/Library/Preferences/jetbrains.*.plist; do
    if [[ -f $f ]]; then
        fn=${f##*/}; key=${fn%.plist}
        echo delete $key from pref and file $f
        defaults delete "${fn%.plist}" 2>/dev/null && rm "$f"
    fi
done


echo
echo "That's it, enjoy ;)"

# Flush preference cache
killall cfprefsd
if [ "$1" = "--launch-agent" ]; then
  echo "Evaluation was reset at $(date)" >> ~/Scripts/logs
fi
