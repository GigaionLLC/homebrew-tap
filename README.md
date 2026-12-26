# Gigaion, LLC: Homebrew tap

Software by [Gigaion, LLC](https://github.com/GigaionLLC) that you can install with [Homebrew](https://brew.sh).

## Available software

| Name | What it is | Works on | Install |
| :--- | :--- | :--- | :--- |
| [Airclone](https://airclone.app) | File manager for cloud storage, powered by rclone | macOS 12 or newer | `brew install --cask gigaionllc/tap/airclone` |

## Install, update, remove

Put the name from the list in place of `NAME`.

| | |
| :--- | :--- |
| Install | `brew install --cask gigaionllc/tap/NAME` |
| Update | `brew update`, then `brew upgrade --cask NAME` |
| Remove | `brew uninstall --cask NAME` |
| Remove, with its settings | `brew uninstall --zap --cask NAME` |

## Where the files come from

This project holds only the recipes. The programs themselves come from the releases page of each project, and Homebrew
checks every download against the checksum in the recipe. A new version is installed and started on a test Mac before it is
offered here.

## Notes

**Airclone:** if it does not find rclone on your Mac, it offers to download it when you first open it. Removing Airclone never
touches your rclone config.

## Questions and problems

Please report them in the project of the program:
[Airclone](https://github.com/GigaionLLC/Airclone/issues)
