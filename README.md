# Ren'Py Import Module Tests

Autowork tests for the Blazium `renpy_import` editor module.

Recognizes a tiny Ren'Py project and writes project.godot plus data/dialogue.json.

Ren'Py is a registered trademark of its owner. Blazium is not affiliated with, sponsored by, or endorsed by Ren'Py or its developers.

## Run locally

Build an editor from `RandomOfNoWhere/blazium` branch `import-renpy`:

```bash
python -m SCons platform=linuxbsd target=editor debug_symbols=no tests=no module_autowork_enabled=yes module_renpy_import_enabled=yes -j$(nproc)
```

From this folder:

```bash
../blazium/bin/blazium.linuxbsd.editor.x86_64 --headless --editor --path . -s run_tests.gd
```

`--editor` is required. The importer registers when the editor starts, and the tests call `ProjectImportService`.

The released Blazium 0.9.83 editor does not contain this module. CI builds `import-renpy` from https://github.com/RandomOfNoWhere/blazium. That branch is the Godot 4.3 line (`blazium-dev` plus the import commits). The Godot 4.8 line does not have this module yet.
