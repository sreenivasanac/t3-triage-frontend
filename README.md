# Triage

A calmer sidebar for the [T3 Code](https://t3.codes) desktop app. It lists the threads that wait on you first and keeps every action behind one ⋯ button. It is for people who run several coding agents at once and lose track of which one needs an answer.

> **Unofficial.** Triage is based on the T3 Code source code. It is not affiliated with, endorsed by or maintained by T3 Tools, Inc.

[Before and after](#before-and-after) · [Install](#install) · [Update](#update) · [Go back](#go-back)

## Before and after

This is a layout change, so it looks the same in any theme. Both images show the same threads, with the pointer on "Fix flaky checkout test".

<img src="docs/screenshots/before-after-light.png" width="760" alt="Before and after comparison of the T3 Code sidebar in the light theme. Left: T3 Code default sidebar with three-line cards and Snooze/Settle on hover. Right: Triage sidebar with Needs you, Working, Pinned, and Recents sections and a single ⋯ menu on hover.">

<img src="docs/screenshots/before-after-dark.png" width="760" alt="Before and after comparison of the T3 Code sidebar in Tokyo Night dark theme, with the same sections and compact two-line rows.">

## What it changes

- **Needs you comes first.** Questions, approvals and failures are at the top, followed by finished work you haven't opened and threads back from a snooze. Working, Pinned, Recents, Snoozed and Settled come after. A pinned thread moves to Working while it runs. When it finishes it waits in Needs you until you open it, then returns to Pinned.
- **Rows say what the agent wants.** The second line shows the question or the command waiting for approval. Other rows show the project there.
- **Open reviews count as waiting on you.** A thread whose agent waits on a [Plannotator](https://github.com/backnotprop/plannotator) review, or on an unanswered vikalpa card, stays in Needs you until you respond.
- **An eye marks watching threads.** It shows on threads that watch a pull request or run a monitor. Hover it to see which one.
- **One button on hover.** Settle and Snooze no longer sit where you click to open a thread. They are in the ⋯ menu, with Pin and the rest.
- **More threads fit.** Rows are two lines of 13 px text, and the model logo is gone from the sidebar.
- **Themes keep working.** Your theme sets the colors, fonts and artwork. It can't resize or rearrange the rows.
- **Old clones stay quiet.** T3 Code can show "Cloned" for the same repository after each reload when a connected environment keeps resending it. Triage skips the notice if the clone finished more than a minute ago.

The chat, the composer, your settings and your threads are T3 Code's own.

### Keyboard

Press <kbd>⌘</kbd> <kbd>.</kbd> (<kbd>Ctrl</kbd> <kbd>.</kbd> on Windows and Linux) to open the menu for the current thread, then one letter. <kbd>⌘</kbd> <kbd>.</kbd> <kbd>P</kbd> pins or unpins, and <kbd>⌘</kbd> <kbd>.</kbd> <kbd>S</kbd> settles.

<img src="docs/screenshots/menu.webp" width="480" alt="The ⋯ menu open on a thread: Unpin P, Snooze Z, Settle S, Mark unread U, Rename R, and more, each with its letter.">

## Install

You need the T3 Code desktop app, version 0.1.17.

> [!WARNING]
> A custom frontend runs with your desktop app's permissions. It can read your conversations, use your connected environments and run commands. Only use it if you trust it. You can read [the changes](source/triage.patch) or [build it yourself](#option-2-build-it-yourself).

### Option 1: Download the prebuilt zip (no build tools needed)

1. Download `triage-dist-v0.1.17.zip` from the [latest GitHub Release](https://github.com/sreenivasanac/t3-triage-frontend/releases/latest) and unzip it anywhere you want to keep it.
2. In T3 Code, choose **View > Use Custom Frontend…**. On Windows and Linux, tap <kbd>Alt</kbd> to show the menu.
3. Pick the unzipped `dist` folder and choose **Trust and Use**.

The window reloads with the new sidebar. Your servers and running agents keep going.

### Option 2: Build it yourself

You need Git, Node 26 and [pnpm](https://pnpm.io/installation). The repository itself is about 3 MB. The script downloads T3 Code's source into `.build/`, applies `source/triage.patch` and writes `dist/`:

```sh
git clone https://github.com/sreenivasanac/t3-triage-frontend.git
cd t3-triage-frontend
scripts/build.sh
```

Then in T3 Code, choose **View > Use Custom Frontend…** and pick `dist/`.

To try another T3 Code version, pass it as an argument: `scripts/build.sh 0.1.18`. If the patch doesn't fit, the script stops and leaves `dist/` alone.

## Update

- **Prebuilt zip:** download the new release zip and replace your `dist` folder. T3 Code sees the new files and reloads its window.
- **Built from source:** run `git pull && scripts/build.sh`.

Each release of Triage is made for one T3 Code version, named in [`source/t3code-version`](source/t3code-version). When T3 Code updates before Triage does, the older sidebar may still work, but T3 Code can warn about it. If something looks wrong, go back to the bundled frontend until the next Triage release.

## Go back

Choose **View > Restore Bundled Frontend**. This works even if the custom frontend is stuck. You can then delete the clone.

## Status

| | |
|---|---|
| T3 Code version | Built for and tested on 0.1.17 |
| macOS | Works. This is where it is developed and used |
| Windows and Linux | Not tested |

Known limits:

- The "Boring sidebar" setting in Labs is off here, because this sidebar groups by what needs you and not by project. The project filter still works.
- Settling several threads by sweeping the pointer down the list is gone with the Settle button. Select several threads and right-click instead.
- Threads in a thread group stay with their group and don't move to Needs you.
- A vikalpa card is recognized once you open its thread in that browser. Before that, the thread is in Needs you as unread, unless you already read it on another device.
- New labels, such as "Needs you", are in English only.

## What is in this repository

| Path | What it holds |
|---|---|
| [`source/triage.patch`](source/triage.patch) | Every change made to T3 Code's source |
| [`source/t3code-version`](source/t3code-version) | The T3 Code version the patch and release build are for |
| [`scripts/build.sh`](scripts/build.sh) | Builds `dist/` locally from T3 Code's source and the patch |

Prebuilt `dist/` archives are attached to [GitHub Releases](https://github.com/sreenivasanac/t3-triage-frontend/releases) instead of committed to git, keeping the repository small.

## Your data

Triage adds no servers, accounts or analytics. It talks to the same T3 Code server as the bundled frontend, and T3 Code's own data handling and analytics settings are unchanged. In the app's local storage it keeps whether the Working section is open, and the ids and times of vikalpa cards it has seen.

## Credits and license

- [T3 Code](https://github.com/pingdotgg/t3code) by T3 Tools, Inc. Triage is a modified version of its web interface.
- [refurnish](https://github.com/maria-rcks/refurnish) by maria-rcks. The code that finds what a thread is asking comes from there.
- [T3 Clawd](https://github.com/rohit3a/t3-clawd) and [t3codex](https://github.com/nk-o/t3codex) gave ideas for sizes and placement.

The code is under the [MIT license](LICENSE). [THIRD-PARTY.md](THIRD-PARTY.md) has refurnish's notice, and `dist/third-party-licenses.json` lists the libraries inside the build. The T3 Code name and logo belong to T3 Tools, Inc. and are not covered by the license ([trademark policy](https://github.com/pingdotgg/t3code/blob/main/TRADEMARK.md)). If you publish your own version, give it your own name.
