# native tree

Build files for applications, and the libraries they need, to pull into your own buildbot.

Each directory is one build file: `package.build`, its patches and other files, the public keys its sources are signed with (`keys/pgp/`), and `release-check.toml`, which tells buildbot where new releases are announced. No binaries are kept here: your build server builds what you add, for your CPU.

```console
$ buildbot add ./hyperfine
$ buildbot build hyperfine
```

`index.toml` lists every package: name, version, description, kind (`application`, `tool` or `library`) and status.

| Status | Means |
|---|---|
| `built` | This build file was built once, as it is, with `package-build`. Not that the program was tried |
| `untested` | It passes the checks below and nobody has built it. Expect some to need a fix |
| `needs-x11` | It uses X11 libraries or an X server, to run or only to be tested, and no switch to build it without them is known. Its dependencies are listed as they are. The tree is for Wayland, so these are here to be sorted out, not recommended |

Every build file here was generated from existing packaging and checked by a program, not by a person. The checks are static: bash and `package-build info` can read it, its fields, checksums and files are there, and nothing in it refers to tools a native system doesn't have. Most aren't complete yet: 1266 of these 2133 need at least one package that isn't here, so it has to be in your own tree first. 91 were built. The first round covers only part of what's planned.

A package without a `release-check.toml` isn't updated by itself.

## Licence

The build files are under 0BSD (`LICENSE`): use them as you like. That covers the packaging, not the programs, whose licences are in each build file's `license` field. Patches under another licence are listed in the `REUSE.toml` beside them, with the licence's text in `LICENSES/`; keep those together.
