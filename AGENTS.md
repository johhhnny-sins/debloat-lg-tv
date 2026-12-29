# Instructions for AI coding agents

This repo frees memory on a rooted LG webOS TV, over SSH from a Windows PC. You are working on someone's real TV, as root.

## Requirements

- Windows 10/11 with Windows PowerShell 5.1 (`powershell`, not `pwsh`) and the OpenSSH client
- An LG TV rooted with Homebrew Channel, turned on, with **SSH Server** on
- Key login. If it asks for a password, let the user run the command themselves

## Workflow

1. Ask for the IP address of the TV and, if needed, the path of the SSH key.
2. Run the simulation. It changes nothing on the TV:
   `powershell -NoProfile -ExecutionPolicy Bypass -File debloat-tv.ps1 -Tv <ip> -Simulate`
3. Explain the lists in plain words, in the user's language. Ask which apps they use, and whether any app must keep running in the background, for example music. Those go to `-Keep`.
4. After the user confirms, and when nobody is watching the TV, run only their choices:
   `powershell -NoProfile -ExecutionPolicy Bypass -File debloat-tv.ps1 -Tv <ip> -CloseBackground -Preload netflix,amazon -Keep com.example.music`
5. Report what was done, refused or skipped. Check again later with `-Status`.

Do not run `debloat-tv.ps1` without `-Simulate`, `-Status`, `-Undo` or a choice: it waits for keyboard answers.

Undo: `powershell -NoProfile -ExecutionPolicy Bypass -File debloat-tv.ps1 -Tv <ip> -Undo`

## Rules

- Never change the TV before the user confirms.
- `-Remove` uninstalls an app, and undo cannot bring it back. Confirm each app by name and say that the user must reinstall it and sign in again.
- Never remove Homebrew Channel, change SSH or telnet, update the firmware, write to system partitions or do a factory reset.
- If the TV refuses a change, report it. Do not look for a bypass.
- Do not read accounts, photos or viewing history on the TV.

## Editing this repo

- `tv/60-debloat-lg-tv` runs as root on the TV with a plain `sh`. Keep it ASCII, with LF line endings.
- `debloat-tv.ps1` fills in its first four settings. Every value it changes must be stored there first, so that `undo` can restore it.
- Call `luna-send` with `</dev/null`. Without it, it can exit silently over SSH.
- Test with `sh test/test.sh`, then with `-Simulate` on a TV.
- `images/demo.gif` is a 10 to 15 second recording of real output. Record it again when the output changes.
- “More free tools” lists the author’s other public tools. When a new one is published, add it here, in all 9 languages.
