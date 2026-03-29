# JetBrains Trial Evaluation Reset for macOS

A comprehensive script to reset the trial evaluation period for all major JetBrains IDEs on macOS, while safely preserving your personalized settings, logs, and caches.

**Disclaimer:** This tool is intended for educational and study purposes only. 

---

## 🚀 Supported Products

This script automatically detects and resets the trial period for the following JetBrains applications:
- IntelliJ IDEA
- WebStorm
- DataGrip
- PhpStorm
- CLion
- PyCharm
- GoLand
- RubyMine
- Rider
- RustRover

## ⚙️ Installation & Usage

You can use this tool either manually (run when needed) or set it up as an automated background service. 

### Option 1: Manual Run
Execute the script whenever your trial expires.
1. Close all active JetBrains applications.
2. Make the script executable (only required once):
   ```bash
   chmod +x runme.sh
   ```
3. Run the script:
   ```bash
   ./runme.sh
   ```
4. Restart your IDE.

### Option 2: Automated Background Agent (Experimental)
Automatically handles closing the IDEs, resetting the trial evaluation, and flushing preference caches on the first day of every month using macOS `launchctl`.

**To setup the automated agent:**
```bash
chmod +x runme.sh
./runme.sh --prepare-env
```

**To remove the automated agent:**
```bash
launchctl unload ~/Library/LaunchAgents/com.jetbrains.reset.plist
rm ~/Library/LaunchAgents/com.jetbrains.reset.plist
```

---

## 🛠 How It Works
When executed, the script performs the following operations:
1. Locates the settings directories for each supported IDE in `~/Library/Application Support/JetBrains/`.
2. Removes specific evaluation key files (`*.key`, `*.license`, `*.token`).
3. Cleans up `evlsprt` parameters in your `options/other.xml` without breaking your config.
4. Removes legacy Java preference plists created by JetBrains in `~/Library/Preferences/`.
5. Flushes the macOS preference cache using `killall cfprefsd`.

---

## ✨ Credits
Special thanks to the original authors and contributors who made this script possible. 

**Modifications & Enhancements by Arifuzzaman Pranto**
- **Website:** [pranto.me](https://pranto.me)
- **GitHub:** [@llxx-lord-xxll](https://github.com/llxx-lord-xxll)
- **LinkedIn:** [Arifuzzaman Pranto](https://www.linkedin.com/in/apranto/)
