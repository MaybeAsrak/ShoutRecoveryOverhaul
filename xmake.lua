set_xmakever("3.0.0")

set_project("ShoutRecoveryOverhaul")
set_version("1.0.0")

set_languages("c++23")
set_warnings("allextra")

-- always build 64-bit Windows, even from Git Bash
set_defaultplat("windows")
set_defaultarchs("windows|x64")

add_rules("mode.debug", "mode.releasedbg")
set_defaultmode("releasedbg")

-- keep package versions fixed (xmake-requires.lock)
set_policy("package.requires_lock", true)

-- one DLL for SE and AE; no VR
set_config("skyrim_se", true)
set_config("skyrim_ae", true)
set_config("skyrim_vr", false)

includes("lib/commonlibsse-ng")

target("ShoutRecoveryOverhaul")
    add_deps("commonlibsse-ng")
    add_rules("commonlibsse-ng.plugin", { name = "ShoutRecoveryOverhaul" })

    -- same defines as the old CMake preset
    add_defines("WIN32_LEAN_AND_MEAN", "NOMINMAX", "UNICODE", "_UNICODE")

    add_files("src/**.cpp")
    add_headerfiles("src/**.h")
    add_includedirs("src")
    set_pcxxheader("src/PCH.h")
