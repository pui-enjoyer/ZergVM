<p align="left">
  <img src="https://github.com/pui-enjoyer/ZergVM/releases/download/v1.3.1/avatar.jpg" alt="ZergVM" width="84" />
</p>

### ZergVM Obfuscation

[Discord](https://dsc.gg/ZergVM) · [Changelog](CHANGELOG.md) · [Macro API](docs/macros.md) · [Acceptable use](docs/policy.md)

ZergVM is a virtualizing obfuscator for LuaJIT (Lua 5.1 / 2.1) with a custom VM, paged lazy bytecode loading, dynamic encryption, and runtime integrity checks. It is designed to protect Lua scripts against static decompilers, tracers, hooks, traffic inspection, and automated LLM-assisted reverse engineering

The current primary target is the LuaJIT runtime embedded in CS:GO Legacy (Gamesense Lua API). The VM binds execution to the host process memory layout so static analysis and out-of-process emulation fail

### Example: before and after

Input: [examples/bullet_tracer.lua](examples/bullet_tracer.lua) (`1294 B`)

![Before obfuscation](https://github.com/pui-enjoyer/ZergVM/releases/download/v1.3.1/before.png)

Output: [examples/bullet_tracer_zerg.lua](examples/bullet_tracer_zerg.lua) (`91516 B`, compiled in `1060 ms` with `v1.3.1`, peak `132/200` LuaJIT locals and `135/250` bytecode slots)

![After obfuscation](https://github.com/pui-enjoyer/ZergVM/releases/download/v1.3.1/after.png)

### Bot build output

![ZergVM Discord bot output](https://github.com/pui-enjoyer/ZergVM/releases/download/v1.3.1/bot-build.png)

### Status and performance

ZergVM `v1.3.1` is currently in free public beta through [Discord](https://dsc.gg/ZergVM). Internal VM changes, syntax edge cases, and active tuning are still ongoing; bug reports with minimal reproductions are tracked there

Running Lua logic inside a custom VM with runtime integrity checks adds CPU overhead per tick compared to plaintext or junk-code obfuscators. Use [macros](docs/macros.md) like `ZERG_FAST` or `ZERG_NO_VIRT` on hot callbacks (`paint`, `create_move`, FFI paths) and avoid putting heavy render loops or large entity scans under maximum virtualization

ZergVM is strictly for protecting developers' own scripts. Automated real-time filtering blocks potentially malicious submissions; see [docs/policy.md](docs/policy.md) for the full policy

### Architecture

| Area | Typical Lua VM | ZergVM |
| --- | --- | --- |
| Bytecode & constants | Prototype and constant tables in memory | Flat binary stream with inline constants |
| Loading | Full blob decrypted on startup | Paged lazy load; startup checks encoded records only |
| Hot paths | Entire script runs inside the VM loop | Hot callbacks and FFI split into sealed native capsules |
| Tamper response | Explicit `error()` checks on hot paths | Cold boundary checks feeding silent state poison |
| Dispatch | Flat opcode table | Per-build ISA shuffle and balanced binary dispatch tree |
| Strings | Decrypted pool or inline byte arrays | Cold string vault keyed to the encoded pool checksum |
