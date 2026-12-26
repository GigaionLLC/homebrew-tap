# Homebrew tap of Gigaion, LLC

[Airclone](https://airclone.app) is a file manager for cloud storage, powered by rclone. To install it on a Mac with
[Homebrew](https://brew.sh):

```
brew install --cask gigaionllc/tap/airclone
```

| | |
| :--- | :--- |
| Update | `brew update`, then `brew upgrade --cask airclone` |
| Remove | `brew uninstall --cask airclone` |
| Remove, with Airclone's settings | `brew uninstall --zap --cask airclone` |

Removing Airclone never touches your rclone config.

This is the same signed and notarized app as on the [Airclone releases page](https://github.com/GigaionLLC/Airclone/releases).
Homebrew checks the download against the checksum in this list. New versions arrive here within a few hours, after they
were installed and started once on a test Mac.

If Airclone does not find rclone on your Mac, it offers to download it when you first open it.

Questions and problems: [Airclone issues](https://github.com/GigaionLLC/Airclone/issues).
