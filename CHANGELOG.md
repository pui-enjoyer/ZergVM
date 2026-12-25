### Changelog

All releases are distributed through [Discord](https://dsc.gg/ZergVM) during public beta

### v1.3.1

Added
- Extra VM hardening layers

Changed
- Improved virtualization and anti-analysis
- Reduced output size (~12%) and minor performance gains
- Stability, macro, and Lua compatibility fixes

### v1.3

Added
- Encrypted cold string vault
- Hardened environment and import integrity checks

Changed
- Expanded per-build polymorphism
- Stricter macro and native region isolation
- Removed plaintext and byte-list bootstrap patterns
- VM semantic and runtime stability fixes
- Smaller output and minor performance cleanup

### v1.2.1

Changed
- Improved virtualization
- Fixed math folding and `string.char` hooks

### v1.2

Added
- Paged lazy bytecode store

Changed
- Optimized macro expansion pipeline
- Reworked VM core with cheaper dispatch and lower per-call overhead
- Improved string and constant encryption
- Removed whole-blob decryption in memory
- Up to 100x FPS gain on script-heavy workloads
- Minor performance fixes

### v1.1

Added
- New runtime integration method
- Core VM refactoring

Changed
- Optimized control-flow flattening (CFF)
- Recoded anti-hook checks
- Reworked the performance guide in Discord
- Improved string and constant encryption
- Improved LuaJIT register allocation
- Minor performance fixes

### v1.0

Added
- Official ZergVM Discord server launch
- Public beta release
