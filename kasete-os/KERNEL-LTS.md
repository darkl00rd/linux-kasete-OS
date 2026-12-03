# Kernel and LTS policy

## What was verified

At the time of this bootstrap, the repository's `master` branch has:

- Kernel Makefile version: `7.4.0-rc5`
- Head commit: `d06ce6f1eb5eeffd4ebcfde345dc34a98131d106`
- The same head commit as the public `torvalds/linux` master branch

The latest commit is authored by Linus Torvalds. This confirms that the current branch is tracking upstream mainline; it does not expose a distinct Kasete patch series to backport.

## Safe first LTS

The initial installed system uses Arch's `linux-lts` package, which is on the Linux 6.18 LTS line at bootstrap time. Kernel.org listed 6.18.66 on 2026-11-30 as a current longterm release, with projected maintenance through December 2028.

The ISO build intentionally installs the distribution package `linux-lts` rather than trying to compile the repository's 7.4-rc5 development tree as an LTS kernel.

## How the fork can become a real LTS fork

1. Identify the actual Kasete-specific commits or patches (if any) that should survive.
2. Start a maintained branch from the upstream 6.18.y longterm tree.
3. Port only those specific patches, one at a time, resolving API and subsystem changes.
4. Build and boot-test the resulting kernel in QEMU, then test hardware on real devices.
5. Package it as a separately named kernel (for example, `linux-kasete-lts`) while keeping stock `linux-lts` as a recovery option.

Do not merge the complete 7.4-rc5 mainline history into 6.18.y. Mainline is a different development line; an LTS backport is a selected patch series, not a version-number substitution.

## Current implementation status

The current build uses Arch's repository-managed `linux-lts` package as the safe baseline. A custom `linux-kasete-lts` package is intentionally not declared until a Kasete patch list exists and has passed build and boot tests.
