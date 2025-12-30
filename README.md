# Extension Folder Organizer

Scripts to sort the files in a folder into subfolders named after each file's extension (e.g., `.pdf`, `.png`). Only the files in the top level of the chosen folder are moved.

## How it works
- Linux/mac script: skips files with no extension and simple dotfiles, ignores the organizer script itself, and avoids overwriting by adding ` (1)`, ` (2)`, etc. on name clashes.
- Windows script: moves items that have an extension into a matching extension folder; the standard `move` prompt handles name clashes if a file already exists.

## Linux (Debian/Ubuntu, Arch, Fedora, etc.)
1) Ensure Bash, `find`, and `realpath` (from coreutils) are available; make the script executable if needed: `chmod +x file_organizer_click.sh`.
2) Put `file_organizer_click.sh` in the folder you want to organize. Double-click and choose “Run as a program” (or open a terminal in that folder and run `./file_organizer_click.sh`).
3) To organize a different folder without moving the script, run: `./file_organizer_click.sh /path/to/target`.
4) Only files in the target folder's top level are moved; subfolders and extension-less files stay in place.

## macOS
1) Install `realpath` if your system lacks it (e.g., `brew install coreutils` and follow Homebrew's path hint so `realpath` is on `PATH`).
2) Finder double-click path: put the script in the target folder, then right-click > “Open With” > “Terminal” (or double-click if macOS shows a Terminal prompt). Confirm any Gatekeeper prompt by choosing “Open.”
3) Terminal path: open Terminal in that folder and run `chmod +x file_organizer_click.sh` once if needed, then `./file_organizer_click.sh` (or `./file_organizer_click.sh /path/to/target` to organize another folder).

## Windows
1) Copy `file organizer.bat` into the folder you want to clean up.
2) Double-click it in Explorer, or run from a Command Prompt opened in that folder: `"file organizer.bat"`.
3) The script creates extension-named folders (including the leading dot) beside your files and moves matching files into them; name conflicts trigger the built-in `move` prompt.

## Tips
- Keep a backup if the folder contains files you cannot risk moving.
- Run the script again after adding new files; it will place only the new items into their extension folders.
