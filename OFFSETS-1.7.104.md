# Shout Recovery Overhaul: offsets for Skyrim 1.7.104

Every address, vtable slot and hardcoded class offset in plugin.cpp. The offsets count from the start of the function with that Address Library ID. The last column is blank to fill in.

## Call hooks

Each must land on a 5-byte call.

| Hook | 1.5.97 | 1.6.1170 | Source | 1.7.104 |
|---|---|---|---|---|
| ShoutRecoveryHook | `41737 + 0xC3` | `42818 + 0xC3` | [plugin.cpp:143](src/plugin.cpp#L143) | |
| ShoutRecoveryMenuHook | `51020 + 0x459` | `51898 + 0x45B` | [plugin.cpp:146](src/plugin.cpp#L146) | |
