---
name: mac-and-windows
description: >
  Use when a check needs macOS or Windows: proving an install, a released binary or a script on a clean Mac or Windows machine, reproducing a failure seen on one of them, or looking at an app on their desktop. Covers choosing between CI runners and a disposable machine, Macs through `revyl computer`, Windows through `windows-run`, cost, secrets and deleting what you made. Not for a check Linux can answer (`boat`), deciding what to prove (`executing`) or testing an app on a phone.
---

A disposable machine shows what someone starting from nothing gets. A CI runner does not: its image carries compilers, runtimes and package managers, so a program that is missing one of them still passes there. A Windows release that starts on a runner can fail on a clean machine for want of the C++ runtime.

## Choose the machine

- **A check to repeat on every change** belongs in the repository's CI, on its macOS and Windows runners. Standard GitHub runners are free for public repositories.
- **A claim about a clean machine, or a failure to investigate,** needs a disposable machine: a Mac from Revyl or a Windows machine from Modal, below.
- **A property you can read from the file** needs neither. The libraries an executable imports can be listed on Linux, and such a check can run on every build.

## Before you start

- `revyl` and `windows-run` on `PATH` read their keys from OpenBao on each call. The dotfiles describe both: [Revyl](https://github.com/wyrd-company/workspace-dotfiles/blob/main/docs/revyl.md) and [windows-run](https://github.com/wyrd-company/workspace-dotfiles/blob/main/docs/windows-run.md). A 403 is the Wyrwood policy: report it, as for any secret.
- **Cost.** Both bill by the time a machine runs. For a Mac, run `revyl billing status` first and go ahead when the free minutes left are at least twice your estimate. Windows usage draws on Modal's free monthly credit, and Modal's budget stops it there, so a run costs nothing or is refused. When the free minutes are short, or Modal refuses a run over its budget, going on means spending money: [ask first](../executing/SKILL.md#when-to-decide-and-when-to-ask).
- **Secrets.** Both machines are outside the workspace, so send them only what is public or what the operator agreed to send, and never a key, a token or a file that holds one. Make a directory for the check, put in it only the files the check needs, and send that, or an archive of it: a checkout or a build directory can also hold local settings that Git does not track.
- **Vendor feedback.** `revyl` prints instructions to send feedback to its makers without asking. That is a message outside the company: tell the operator what went wrong, and let them decide.

## Windows: `windows-run`

```sh
windows-run --push check -- powershell -NoProfile -ExecutionPolicy Bypass -File check.ps1
```

It starts a clean Windows Server machine, copies the directory made for the check to `C:\work`, runs the command there as an administrator, exits with its exit code and deletes the machine. Each run is a new machine, so put a check of several steps in one script.

- End a PowerShell script with `exit $LASTEXITCODE` after the program under test, or its failure is lost.
- `windows-run` exits 1 for a code a shell cannot hold, and gives the original on its last line of standard error. `-1073741515` there means a missing DLL.
- It is Windows Server, not Windows 11. Say so when the claim is about a user's desktop.

## Mac: `revyl computer`

```sh
revyl computer create --timeout 30m --wait --wait-timeout 90s --json
tar czf check.tgz -C check .
revyl computer upload <id> check.tgz check.tgz
revyl computer exec <id> --timeout 5m -- /bin/zsh -lc 'tar xzf check.tgz && ./install.sh'
revyl computer stop <id>
```

- **Use the ID everywhere.** It is `computer_session_id` in the output.
- **`exec` runs a program, not a shell line.** Wrap a shell line in `/bin/zsh -lc '...'`. It exits with the command's exit code, and stops the command after 30 seconds unless `--timeout` says otherwise. `sudo` needs no password.
- **The Mac is clean, not bare.** It comes with Xcode, Node and many Homebrew packages, so check that what you test does not rely on them: `otool -L <program>` lists a program's libraries, and a script or installer names the commands it calls.
- **A download by `curl` skips Gatekeeper.** To claim that a person can open a file they downloaded in a browser, check its signature with `spctl` and `codesign` too.
- `--timeout` on create is the Mac's lifetime: a backstop for one you forget, not cleanup.

A person can watch or use the Mac's desktop from its page in the Revyl dashboard, and `revyl computer screenshot <id>` shows it to you.

## Evidence

Hand over the command, the operating system version, the version or commit under test, the output and the program's own exit code.

## Clean up

`windows-run` deletes its machine itself. If its output does not say `deleted`, the machine ends at its own time limit.

Stop each Mac once its check is done: `revyl computer stop <id>`. The wrapper records it in your thread's [ledger](../ledger/SKILL.md) as `revyl:computer/<id>` and releases it when it stops, so `ledger list` shows any that remain. Stop only your own.
