# native tree

Build files to pull into your own buildbot: a text-mode system, a desktop, and applications with the libraries they need. There are no binaries here; your build server builds what you add, for your CPU.

Browse them at <https://native.lan/packages/>.

```console
$ buildbot add ./hyperfine       # from a copy of this tree
$ buildbot build hyperfine
```

With this tree's address as `tree_upstream` in `/etc/buildbot.toml`, `buildbot add hyperfine` takes it from here by name.

Each directory is one build file with its patches, the public keys its sources are signed with, and mostly a `release-check.toml`, which tells buildbot where new releases are announced; without one a package isn't updated by itself. `index.toml` lists them all, with their category, tier and status. If a package needs one that isn't here, that one has to be in your own tree first.

## Tiers

- `base`: a text-mode install, and what it needs to run.
- `desktop`: what the native desktop adds. Its toolkits still bring some X11 libraries.
- `catalogue`: everything else.

Where `index.toml` says `system = true`, the package does more than put a program on the system (a daemon, udev rules, a setuid program), so read it first.

`needs-x11` in its `status` means that the program uses X11 and has no switch to turn that off. A `note` says what else a package needs.

## Licence

The build files are under 0BSD (`LICENSE`). That covers the packaging, not the programs, whose licences are in each build file's `license` field. Patches under another licence are listed in the `REUSE.toml` beside them, with the text in `LICENSES/`; keep those together. Base and desktop, and what they need to be built, don't have these lists yet: a patch there may be under the licence of the program it changes.
