-- atm_simulator build definition (xmake)
--
-- Everything is configured with `xmake f` (or `just configure`):
--     xmake f -m release --native=y --lto=off
--     xmake f --menu                 -- interactive TUI listing every option
--     xmake f --werror=n             -- warnings no longer fail the build
-- Then `xmake` compiles with the saved configuration.

set_xmakever("3.1.2")
set_project("atm_simulator")
set_version("0.1.0")

-- `set_defaultmode` only matters when nobody ran `xmake f` yet.
set_defaultmode("debug")
add_rules("mode.debug", "mode.release")

-- Language mode flags are strict.
set_languages("c++23")

-- Write compile_commands.json into build/ (that is where .clangd looks).
add_rules("plugin.compile_commands.autoupdate", { outputdir = "build", lsp = "clangd" })

option("sanitizers", {
    showmenu = true, default = "auto", values = { "auto", "on", "off" },
    description = "Debug builds: ASan/UBSan where the toolchain supports them (auto = best effort)"
})
option("stdlib_checks", {
    showmenu = true, default = true,
    description = "Debug builds: standard library debug mode / hardening (_GLIBCXX_DEBUG, libc++ debug hardening)"
})
option("hardening", {
    showmenu = true, default = true,
    description = "Stack protector, control-flow protection, _FORTIFY_SOURCE, RELRO/now, /GS and /guard:cf"
})
option("lto", {
    showmenu = true, default = "auto", values = { "auto", "on", "off" },
    description = "Release builds: link-time optimization (auto = only if the toolchain can link it)"
})
option("native", {
    showmenu = true, default = false,
    description = "Release builds: tune for the build machine (-march=native). Not portable!"
})
option("extra_warnings", {
    showmenu = true, default = true,
    description = "Warnings beyond -Wall -Wextra -Wpedantic (-Wshadow, -Wconversion, ... or the MSVC /w1xxxx set)"
})
option("werror", {
    showmenu = true, default = true,
    description = "Treat warnings as errors. Turn off with --werror=n if a new compiler adds a warning"
})

-- ---------------------------------------------------------------------------
-- Target
-- ---------------------------------------------------------------------------
target("atm_simulator")
    set_kind("binary")
    set_default(true)

    -- Sources are listed explicitly on purpose (no globbing).
    add_files(
        "src/main.cpp",
        "src/data/money.cpp",
        -- "src/data/account.cpp",  -- add once it compiles
        -- "src/logic/bank.cpp",    -- add once logic/ is implemented
        "src/ui/login.cpp",
        "src/ui/menu.cpp",
        "src/ui/receipt.cpp",
        "src/util/io.cpp"
    )
    add_includedirs("src")
    add_options("sanitizers", "stdlib_checks", "hardening", "lto", "native", "extra_warnings", "werror")

    on_config(function (target)
        import("lib.detect.check_cxsnippets")

        -- Everything below branches on the *target* platform and the compiler
        -- actually in use, so cross builds (e.g. zig/xwin) behave correctly.
        local msvc_like = target:has_tool("cxx", "cl", "clang_cl")
        local debug     = is_mode("debug")
        local release   = is_mode("release")
        local windows   = target:is_plat("windows", "mingw")
        local linux     = target:is_plat("linux")

        local function choice(name)
            local value = get_config(name) or "auto"
            if value ~= "auto" and value ~= "on" and value ~= "off" then
                raise("option '%s' must be auto, on or off (got '%s')", name, tostring(value))
            end
            return value
        end

        -- Can the toolchain compile *and link* with these flags?
        local function links_with(flags)
            return check_cxsnippets("int main() { return 0; }",
                { target = target, sourcekind = "cxx", cxxflags = flags, ldflags = flags }) and true or false
        end

        -- C++23 library headers needed by the code base
        -- (GCC >= 14, Clang >= 18 with a matching stdlib, MSVC >= 19.37)
        for _, header in ipairs({ "print", "expected", "format" }) do
            if not target:has_cxxincludes(header) then
                raise("Missing C++23 header <%s>. Use GCC >= 14, Clang >= 18 with a matching standard library, or MSVC 2022 >= 17.7.", header)
            end
        end

        -- Warnings ------------------------------------------------------------
        if has_config("werror") then
            target:set("warnings", "allextra", "pedantic", "error")
        else
            target:set("warnings", "allextra", "pedantic")
        end

        -- Flags unknown to the active compiler are dropped by xmake automatically.
        if msvc_like then
            -- Conformance / encoding: always on
            target:add("cxxflags", "/permissive-", "/utf-8", "/Zc:__cplusplus", "/Zc:inline", "/Zc:preprocessor", "/EHsc")
            if has_config("extra_warnings") then
                target:add("cxxflags",
                    "/w14242", "/w14254", "/w14263", "/w14265", "/w14287", "/we4289",
                    "/w14296", "/w14311", "/w14545", "/w14546", "/w14547", "/w14549",
                    "/w14555", "/w14619", "/w14640", "/w14826", "/w14905", "/w14906",
                    "/w14928")
            end
        elseif has_config("extra_warnings") then
            target:add("cxxflags",
                "-Wshadow", "-Wconversion", "-Wsign-conversion", "-Wold-style-cast",
                "-Wcast-align", "-Wcast-qual", "-Wnon-virtual-dtor", "-Woverloaded-virtual",
                "-Wnull-dereference", "-Wdouble-promotion", "-Wformat=2",
                "-Wimplicit-fallthrough", "-Wmisleading-indentation", "-Wextra-semi",
                "-Wunused", "-Wundef", "-Wswitch-enum", "-Wpointer-arith",
                "-Wmissing-declarations", "-Wredundant-decls")
            -- Compiler-specific sets (kept apart so no flag is ever "unknown")
            if target:has_tool("cxx", "gcc", "gxx") then
                target:add("cxxflags", "-Wduplicated-cond", "-Wduplicated-branches", "-Wlogical-op",
                           "-Wuseless-cast", "-Wsuggest-override")
            elseif target:has_tool("cxx", "clang", "clangxx") then
                target:add("cxxflags", "-Wcomma", "-Wloop-analysis", "-Wheader-hygiene", "-Wthread-safety")
            end
        end

        -- Platform defines ------------------------------------------------------
        if windows then
            target:add("defines", "NOMINMAX", "WIN32_LEAN_AND_MEAN", "UNICODE", "_UNICODE")
        end

        -- Debug -----------------------------------------------------------------
        if debug then
            if has_config("stdlib_checks") and not msvc_like then
                -- MSVC's debug CRT already has iterator debugging. Each stdlib
                -- ignores the other one's macros, so both sets are always passed.
                target:add("cxxflags",
                    "-U_LIBCPP_HARDENING_MODE", "-D_LIBCPP_HARDENING_MODE=_LIBCPP_HARDENING_MODE_DEBUG",
                    "-D_GLIBCXX_DEBUG", "-D_GLIBCXX_DEBUG_PEDANTIC", "-D_GLIBCXX_ASSERTIONS",
                    { force = true })
            end

            if has_config("hardening") then
                if msvc_like then
                    target:add("cxxflags", "/sdl", "/GS", "/guard:cf")
                    target:add("ldflags", "/guard:cf")
                else
                    target:add("cxxflags", "-fstack-protector-strong", "-fstack-clash-protection", "-fcf-protection")
                end
            end

            -- Sanitizers: verify the runtime links before committing to it.
            local san = choice("sanitizers")
            if san ~= "off" then
                local flags
                if msvc_like then
                    flags = { "/fsanitize=address" }                  -- MSVC: ASan only
                elseif windows then
                    flags = nil                                       -- MinGW ships no sanitizer runtimes
                elseif linux then
                    flags = { "-fsanitize=address,undefined,float-divide-by-zero,float-cast-overflow",
                              "-fno-sanitize-recover=undefined" }
                else
                    flags = { "-fsanitize=address,undefined" }
                end

                if flags and links_with(flags) then
                    target:add("cxxflags", flags, { force = true })
                    if not msvc_like then
                        target:add("cxxflags", "-fno-omit-frame-pointer")
                        target:add("ldflags", flags, { force = true })
                        target:add("shflags", flags, { force = true })
                    end
                    vprint("sanitizers enabled: %s", table.concat(flags, " "))
                elseif san == "on" then
                    raise("sanitizers=on but the toolchain cannot link a sanitizer runtime for this target")
                else
                    cprint("${yellow}sanitizers unavailable with this toolchain; continuing without them${clear}")
                end
            end

        -- Release ---------------------------------------------------------------
        elseif release then
            target:add("defines", "NDEBUG")   -- assert() off in release builds only

            if msvc_like then
                target:add("cxxflags", "/Oi", "/Gy")
                target:add("ldflags", "/OPT:REF", "/OPT:ICF")
            else
                target:add("cxxflags", "-fno-plt", "-fvisibility=hidden", "-fvisibility-inlines-hidden",
                           "-ffunction-sections", "-fdata-sections")
                if linux or windows then
                    target:add("ldflags", "-Wl,--gc-sections")
                end
            end

            if has_config("hardening") then
                if msvc_like then
                    target:add("cxxflags", "/guard:cf")
                    target:add("ldflags", "/guard:cf")
                else
                    target:add("cxxflags", "-U_FORTIFY_SOURCE", "-D_FORTIFY_SOURCE=2",
                               "-fstack-protector-strong", "-fstack-clash-protection", "-fcf-protection",
                               { force = true })
                    if linux then
                        target:add("ldflags", "-Wl,-z,relro", "-Wl,-z,now")
                    end
                end
            elseif msvc_like then
                target:add("cxxflags", "/GS-")
            end

            -- LTO
            local lto = choice("lto")
            if lto ~= "off" then
                local flag
                if msvc_like then
                    target:add("cxxflags", "/GL")
                    target:add("ldflags", "/LTCG")
                    vprint("LTO enabled")
                else
                    flag = target:has_tool("cxx", "clang", "clangxx") and "-flto=thin" or "-flto=auto"
                    if links_with({ flag }) then
                        target:add("cxxflags", flag, { force = true })
                        target:add("ldflags", flag, { force = true })
                        vprint("LTO enabled: %s", flag)
                    elseif lto == "on" then
                        raise("lto=on but the toolchain cannot link with " .. flag)
                    end
                end
            end

            -- Machine-specific tuning
            if has_config("native") then
                target:add("cxxflags", msvc_like and "/arch:AVX2" or "-march=native")
            end
        end
    end)
target_end()
