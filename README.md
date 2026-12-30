# Debloat LG TV: Free Up Memory on a Slow webOS TV, Reversible

![A hand holding a TV remote in front of the words Debloat LG TV](images/banner.png)

**English** · [中文](README.zh-CN.md) · [हिन्दी](README.hi.md) · [Español](README.es.md) · [العربية](README.ar.md) · [Français](README.fr.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Română](README.ro.md)

Debloat LG TV frees memory on a **rooted** LG webOS TV, from a Windows PC. It closes the apps you left in the background, stops LG from starting apps you did not open, and can uninstall the ones you never use. It keeps LG's original values on the TV, so **Undo.bat** can put them back.

**Used on:** LG 50QNED80 (webOS 25, version 10.3.2), a TV with 1.2 GB of memory

<p align="center">
<a href="../../archive/refs/heads/main.zip"><img src="https://img.shields.io/badge/Download_for_Windows_%28ZIP%29-1F5FBF?style=for-the-badge&logo=windows&logoColor=white" alt="Download for Windows (ZIP)" height="46"></a>
&nbsp;
<a href="https://buy.stripe.com/5kQ8wQ01hbys7MVbGQ5wI01"><img src="https://img.shields.io/badge/Leave_a_tip-635BFF?style=for-the-badge&logo=stripe&logoColor=white" alt="Leave a tip" height="46"></a>
</p>

**Why this one**

- **Works by itself**: it closes any app left in the background, day after day
- **Simulation first**: **Simulate.bat** shows what would change and changes nothing
- **Nothing to install on Windows**: it uses the PowerShell and SSH already there

> [!NOTE]
> **Early version (0.1), tested on one TV.** Run the simulation first and check the app lists.

![Demo: Debloat LG TV](images/demo.gif)

## What has been tested

| Setup | Status |
|---|---|
| LG 50QNED80, webOS 10.3.2, firmware 33.31.75, with CleanYourTV installed | Simulation, closing, `-Keep`, preload off, uninstalling a test app, start after a restart, undo. With YouTube closed, available memory went from 229 to 249 MB in that one test. |
| Login with a password instead of an SSH key | Not tested |
| Simulated TV | Automatic tests for closing, keeping, preload and undo |
| Other LG models and webOS versions | Not tested. The tool stops if the TV does not answer as expected. |
| LG TVs without root | Does not work |

## What it does

| Step | Change |
|---|---|
| Closes background apps | An app left in the background closes after 5 to 10 minutes. The app on screen, LG's own apps, Homebrew Channel and CleanYourTV stay open. Nothing closes while the screensaver is on. |
| Turns off preloading | LG starts some apps by itself so that they open faster, for example Netflix or Prime Video. You choose which ones stop. They may take a few seconds longer to open. |
| Uninstalls apps | Only the ones you pick, and only if the TV marks them as removable. |

It does not block ads or tracking. For that, use [CleanYourTV](https://github.com/lasharor/cleanyourtv-WebOS): the two work together.

## Prerequisites and dependencies

| What | Needed? | How you get it |
|---|---|---|
| LG webOS TV, **rooted** | Yes | Check your model on [CanI.RootMy.TV](https://cani.rootmy.tv/), then follow the [webosbrew guide](https://www.webosbrew.org/rooting/). Rooting has its own risks. |
| [Homebrew Channel](https://github.com/webosbrew/webos-homebrew-channel) | Yes | Usually installed when you root the TV. It starts the script each time the TV boots. |
| SSH Server turned on | Yes | On the TV: Homebrew Channel → Settings → **SSH Server**, then restart the TV |
| Windows 10 or 11 | Yes | |
| Windows PowerShell 5.1 and OpenSSH Client | Yes | Included in Windows. If `ssh` is missing: Settings → System → Optional features. |
| TV and PC on the same network | Yes | |
| Internet connection | Only to download | |

You do not need Python, Node.js, the LG developer tools or a USB stick.

## Quick start

![Four steps: turn on SSH, simulate, start, undo](images/steps.png)

1. Turn the TV on. Find its IP address in the TV's network settings.
2. Extract the whole ZIP. Do not run it from inside the archive.
3. Open **Simulate.bat** and type the IP address. It shows what could change and changes nothing.
4. Open **Start.bat** and answer `y` or `n`.
5. If you play music in the background, type that app's ID when it asks which apps must stay open. The IDs are in the simulation, in brackets.

If SSH asks for a password and you never changed it, it is `alpine`. Set up an [SSH key](#faq) afterwards: with the default password, anyone on your network can control the TV.

Example output of `Simulate.bat`, shortened:

![Simulate.bat listing open apps, preloaded apps and removable apps](images/simulation.png)

## Undo

Open **Undo.bat** and type the IP address. The script leaves the TV and preloading goes back to LG's values. It works from any PC, because the original values are kept on the TV.

**Uninstalled apps do not come back.** Reinstall them from LG Content Store and sign in again.

If the PC is not available, run this on the TV as root:

```sh
sh /var/lib/webosbrew/init.d/60-debloat-lg-tv undo
```

## Command line

```powershell
powershell -ExecutionPolicy Bypass -File .\debloat-tv.ps1 -Tv 192.168.1.50 -Simulate
powershell -ExecutionPolicy Bypass -File .\debloat-tv.ps1 -Tv 192.168.1.50 -CloseBackground -Preload netflix,amazon
powershell -ExecutionPolicy Bypass -File .\debloat-tv.ps1 -Tv 192.168.1.50 -Status
powershell -ExecutionPolicy Bypass -File .\debloat-tv.ps1 -Tv 192.168.1.50 -Undo
```

- `-CloseBackground`: closes apps left in the background
- `-Keep`: app IDs that must stay open, separated by commas
- `-Preload`: app IDs that LG must not start by itself
- `-Remove`: app IDs to uninstall
- `-Status`: whether the script runs, and what it closed since the TV started
- `-Key`: the path of your SSH key, if it is not in the default place

With any of the first four, the script asks no questions and changes only what you list. A second run adds to the first.

## Use it with Claude Code, Codex or another AI CLI

[`AGENTS.md`](AGENTS.md) tells the agent how to work on the TV safely. Codex reads it automatically, and Claude Code loads it through `CLAUDE.md`. In any other tool, ask it to read `AGENTS.md` first.

```
git clone https://github.com/johhhnny-sins/debloat-lg-tv
cd debloat-lg-tv
```

Start your tool in that folder, then paste:

> Read AGENTS.md. My rooted LG TV is at 192.168.1.50. Run the simulation, explain what each app does, and ask me before you change anything.

## How it compares

| Tool | Size | Main job |
|---|---|---|
| **Debloat LG TV** | **0.6 MB** | Closes background apps to free memory |
| [own-your-glass 0.8.14](https://github.com/JulioFerrero/own-your-glass) | 1.1 MB | Privacy settings |
| [lg-debloat 0.3](https://github.com/ChrisTitusTech/lg-debloat) | 6.8 MB | Hides ads and promotions |
| [CleanYourTV 1.6.41](https://github.com/lasharor/cleanyourtv-WebOS) | 7.4 MB | New Home screen, ads off |

Checked on 30 December 2026. In one test, available memory went from 229 to 249 MB. The other tools do more for ads and privacy.

## Alternatives

| Tool | Better if you want |
|---|---|
| [CleanYourTV](https://github.com/lasharor/cleanyourtv-WebOS) | A new Home screen, ads and telemetry off, compressed memory. It can turn off preloading too. |
| [lg-debloat](https://github.com/ChrisTitusTech/lg-debloat) | Ad tiles hidden, promotions and content recognition off, Linux support |
| [own-your-glass](https://github.com/JulioFerrero/own-your-glass) | Privacy first: microphones, tracking and consents |

This one is for TVs with little memory: it keeps closing the apps you leave open.

## FAQ

**Can I use it without root?** No. LG does not let normal apps close other apps or change preloading.

**Will I lose my place in Netflix or YouTube?** The app starts again from its first screen if you come back after it was closed. Your account stays signed in.

**Can it break the TV?** It does not change the firmware or system partitions. It adds one script, which Undo removes. If the TV misbehaves, run **Undo.bat** and restart it.

**"Cannot connect"?** Check that the TV is on, that the IP address is right and that SSH Server is on in Homebrew Channel. SSH starts only after a restart of the TV.

**How do I use an SSH key instead of the password?** Run `ssh-keygen` in PowerShell, then add the contents of the `.pub` file as a line in `/home/root/.ssh/authorized_keys` on the TV. Homebrew Channel turns off the default password when that file exists.

**An app still starts by itself.** LG resets preloading when the TV starts. The script turns it off again within about 3 minutes, then checks every 5 minutes. If CleanYourTV manages that app, change it there.

**Does it survive a firmware update?** An update can remove root, and the script with it. Homebrew Channel has an option that blocks updates. On our webOS 25 test TV that option did not cover `nsu.lge.com` and `snu-dev.lge.com`, and in December 2026 the TV still offered webOS 26, without installing it. Keep automatic updates off and do not accept the offer. We also blocked both addresses in `/etc/hosts`. Homebrew Channel rebuilds that file at every start, so the lines must be added again each time. We have not confirmed that this alone stops the download.

## More free tools

- [Remap LG Remote](https://github.com/johhhnny-sins/remap-lg-remote): Make any button of an LG Magic Remote work as another one, on a rooted webOS TV
- [SD Archive](https://github.com/johhhnny-sins/sd-archive): Copy SD cards to two drives and verify every file
- [Wedding Auto Exposure](https://github.com/johhhnny-sins/lightroom-wedding-auto-exposure): Batch exposure and white balance in Lightroom Classic, learned from your own edits
- [RAW Cleanup](https://github.com/johhhnny-sins/raw-cleanup): Find the RAW photos you never exported and move them aside
- [Photo Archive Shrinker](https://github.com/johhhnny-sins/photo-archive-shrinker): Make delivered JPG photos about three times smaller, with undo
- [Android Photo Backup](https://github.com/johhhnny-sins/android-photo-backup): Copy photos from an Android phone to a PC over USB, verified
- [Debloat Android](https://github.com/johhhnny-sins/debloat-android): Turn off Android bloatware over ADB, no root, reversible
- [Live Radio Translator](https://github.com/johhhnny-sins/live-radio-translator): Turn foreign radio into text on your PC, with an MCP server for Claude
- [WordPress Git Backup](https://github.com/johhhnny-sins/wordpress-git-backup): Keep the history of your WordPress pages and posts in Git

## Contributing

Open an [issue](../../issues) with your TV model, webOS and firmware version, what worked and what did not. The text from **Simulate.bat** helps. Remove apps you want to keep private, and do not post passwords or SSH keys.

Questions or ideas? Ask in [Discussions](../../discussions).

## License

[PolyForm Noncommercial 1.0.0](LICENSE). Free for noncommercial use. For commercial use, ask first in an [issue](../../issues). Independent project, not affiliated with LG, Netflix, Amazon, Google or the webosbrew project. Use at your own risk.

How LG's preload service works was learned from the documentation in [CleanYourTV](https://github.com/lasharor/cleanyourtv-WebOS) (MIT). No code was copied.

The banner uses two photos from Pixabay ([main photo](https://pixabay.com/photos/netflix-peliculas-youtube-digital-3733812/), [thumbs-up](https://pixabay.com/photos/hand-finger-like-arm-thumbs-up-5983039/)), which stay under the [Pixabay Content License](https://pixabay.com/service/license-summary/).
