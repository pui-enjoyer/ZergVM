### Macro API

[Back to README](../README.md) · [Discord](https://dsc.gg/ZergVM)

Define these fallbacks as globals in your source so scripts run unprotected during development:

```lua
if not ZERG_OBFUSCATED then
    function ZERG_VM(f) return f end
    function ZERG_FAST(f) return f end
    function ZERG_NO_VIRT(f) return f end
    function ZERG_INLINE(f) return f end
    function ZERG_ENCSTR(s) return s end
    function ZERG_ENCNUM(n) return n end
    function ZERG_OPAQUE(b) return b end
    function ZERG_CRASH() end
    function ZERG_CHECK_ENV() return true end
    function ZERG_MEM_CHECK() return true end
    function ZERG_ASSERT_EQ(a, b) assert(a == b) end
end
```

| Macro | Description |
| --- | --- |
| `ZERG_OBFUSCATED` | Boolean flag; evaluates to `true` in protected builds |
| `ZERG_CRASH()` | Triggers an immediate unrecoverable VM failure (access violation) |
| `ZERG_CHECK_ENV()` | Runs inlined environment and import integrity probes |
| `ZERG_MEM_CHECK()` | Binds execution to the target CS:GO / Gamesense process memory; corrupts VM state and terminates outside the host process |
| `ZERG_ASSERT_EQ(a, b)` | Branchless equality check for license/key validation; corrupts VM state on mismatch without explicit `if` branches |
| `ZERG_ENCSTR(str)` | Encrypts string literals at build time so no plaintext strings sit in the bytecode |
| `ZERG_ENCNUM(num)` | Encodes numeric constants using mixed Boolean-arithmetic (MBA) polynomials to obscure offsets |
| `ZERG_OPAQUE(bool)` | Inserts non-linear opaque predicates to defeat static dead-code elimination |
| `ZERG_FAST(fn)` / `ZERG_JIT(fn)` | Compiles high-frequency callbacks (`paint`, `create_move`, UI handlers) via Fast-CFF to limit frame-time impact |
| `ZERG_NO_VIRT(fn)` | Emits linear code without dispatcher loops; intended for high-speed FFI callbacks |
| `ZERG_VM(fn)` | Enforces full VM virtualization and state-machine flattening |
| `ZERG_INLINE(fn)` | Inlines the function body into every call site, obscuring call graphs in IDA/Ghidra |
