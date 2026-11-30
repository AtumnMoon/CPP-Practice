project(
  'atm_simulator',
  'cpp',
  version: '0.1.0',
  meson_version: '>=1.1.0',
  # These are only *defaults*: override any of them with -D<name>=<value>
  # (e.g. -Dwerror=true -Dcpp_std=c++26 -Db_pie=false).
  default_options: [
    'cpp_std=c++23',
    'warning_level=3',       # -Wall -Wextra -Wpedantic  |  /W4
    'werror=false',
    'b_ndebug=if-release',   # assert() off in release builds only
    'b_pie=true',
    'default_library=static',
  ],
)

cpp = meson.get_compiler('cpp')
cc_id = cpp.get_id()
host = host_machine.system()
is_msvc_like = cc_id in ['msvc', 'clang-cl']

# Build "kind" is derived from the builtin debug/optimization options, not from
# a hardcoded list of buildtype names, so `-Dbuildtype=...` and
# `-Ddebug=... -Doptimization=...` both behave sensibly:
#   debug   : debug info on + -O0/-Og            (buildtype=debug)
#   release : -O2/-O3/-Os                        (release, minsize, debugoptimized)
#   neither : plain, -O1, or debug info off at -O0: only user flags apply
opt_level = get_option('optimization')
is_debug = get_option('debug') and opt_level in ['0', 'g']
is_release = opt_level in ['2', '3', 's']
build_kind = 'other'
if is_debug
  build_kind = 'debug'
elif is_release
  build_kind = 'release'
endif

sanitizers_opt = get_option('sanitizers')
lto_opt = get_option('lto')
hardening = get_option('hardening')
stdlib_checks = get_option('stdlib_checks')
extra_warnings = get_option('extra_warnings')
native = get_option('native')

# ---------------------------------------------------------------------------
# Needs GCC >= 14, Clang >= 18 (with a recent libstdc++/libc++), MSVC >= 19.37
# ---------------------------------------------------------------------------
foreach header : ['print', 'expected', 'format']
  if not cpp.has_header(header)
    error(
      'Missing C++23 header <@0@>. Use GCC >= 14, Clang >= 18 with a matching standard library, or MSVC 2022 >= 17.7.'.format(header),
    )
  endif
endforeach

# ---------------------------------------------------------------------------
# Warnings
# Flags unknown to the active compiler are dropped by get_supported_arguments()
# ---------------------------------------------------------------------------
warning_args = []
if is_msvc_like
  # Conformance / encoding: always on (these are language-mode flags, not opinions)
  warning_args += ['/permissive-', '/utf-8', '/Zc:__cplusplus', '/Zc:inline', '/Zc:preprocessor', '/EHsc']
  if extra_warnings
    warning_args += [
      '/w14242', '/w14254', '/w14263', '/w14265', '/w14287', '/we4289',
      '/w14296', '/w14311', '/w14545', '/w14546', '/w14547', '/w14549',
      '/w14555', '/w14619', '/w14640', '/w14826', '/w14905', '/w14906',
      '/w14928',
    ]
  endif
elif extra_warnings
  warning_args += cpp.get_supported_arguments(
    '-Wshadow',
    '-Wconversion',
    '-Wsign-conversion',
    '-Wold-style-cast',
    '-Wcast-align',
    '-Wcast-qual',
    '-Wnon-virtual-dtor',
    '-Woverloaded-virtual',
    '-Wnull-dereference',
    '-Wdouble-promotion',
    '-Wformat=2',
    '-Wimplicit-fallthrough',
    '-Wmisleading-indentation',
    '-Wextra-semi',
    '-Wunused',
    '-Wundef',
    '-Wswitch-enum',
    '-Wpointer-arith',
    '-Wmissing-declarations',
    '-Wredundant-decls',
    # GCC only (silently skipped by Clang)
    '-Wduplicated-cond',
    '-Wduplicated-branches',
    '-Wlogical-op',
    '-Wuseless-cast',
    '-Wsuggest-override',
    # Clang only (silently skipped by GCC)
    '-Wcomma',
    '-Wloop-analysis',
    '-Wheader-hygiene',
    '-Wthread-safety',
  )
endif

# ---------------------------------------------------------------------------
# Platform defines
# ---------------------------------------------------------------------------
platform_args = []
if host == 'windows'
  platform_args += ['-DNOMINMAX', '-DWIN32_LEAN_AND_MEAN', '-DUNICODE', '-D_UNICODE']
endif

# ---------------------------------------------------------------------------
# Debug: sanitizers + standard library checks + hardening
# Release: hardening + LTO + (optionally) -march=native
# ---------------------------------------------------------------------------
compile_args = []
link_args = []
sanitizers_active = false
lto_active = false

if is_debug
  # --- Standard library checks ---------------------------------------------
  if stdlib_checks and not is_msvc_like
    # (MSVC's debug CRT already enables iterator debugging, _ITERATOR_DEBUG_LEVEL=2)
    if cpp.has_header_symbol('version', '_LIBCPP_VERSION')
      compile_args += ['-U_LIBCPP_HARDENING_MODE', '-D_LIBCPP_HARDENING_MODE=_LIBCPP_HARDENING_MODE_DEBUG']
    elif cpp.has_header_symbol('version', '__GLIBCXX__')
      compile_args += ['-D_GLIBCXX_DEBUG', '-D_GLIBCXX_DEBUG_PEDANTIC', '-D_GLIBCXX_ASSERTIONS']
    endif
  endif

  # --- Hardening -----------------------------------------------------------
  if hardening
    if is_msvc_like
      compile_args += ['/sdl', '/GS', '/guard:cf']
      link_args += ['/guard:cf']
    else
      compile_args += cpp.get_supported_arguments(
        '-fstack-protector-strong',
        '-fstack-clash-protection',
        '-fcf-protection',
      )
    endif
  endif

  # --- Sanitizers ----------------------------------------------------------
  # If the user passed -Db_sanitize=..., Meson applies it itself: stay out of the way.
  if get_option('b_sanitize') != 'none'
    message('Sanitizers: using -Db_sanitize=' + get_option('b_sanitize'))
    sanitizers_active = true
  elif not sanitizers_opt.disabled()
    san_flags = []
    if is_msvc_like
      san_flags = ['/fsanitize=address']             # MSVC: ASan only
    elif host == 'windows'
      # MinGW GCC/Clang ship no usable sanitizer runtimes.
      # (clang targeting the MSVC ABI is handled by the clang-cl branch.)
      san_flags = []
    elif host == 'linux'
      san_flags = ['-fsanitize=address,undefined,float-divide-by-zero,float-cast-overflow', '-fno-sanitize-recover=undefined']
    else
      san_flags = ['-fsanitize=address,undefined']
    endif

    if san_flags.length() > 0
      # Verify the toolchain can actually link the runtime before committing to it
      if cpp.links('int main() { return 0; }', args: san_flags, name: 'sanitizer runtime')
        compile_args += san_flags
        if not is_msvc_like
          compile_args += cpp.get_supported_arguments('-fno-omit-frame-pointer')
          link_args += san_flags
        endif
        sanitizers_active = true
        message('Sanitizers enabled:', ' '.join(san_flags))
      elif sanitizers_opt.enabled()
        error('sanitizers=enabled but the toolchain cannot link: ' + ' '.join(san_flags))
      else
        warning('Sanitizers unavailable with this toolchain; continuing without them.')
      endif
    elif sanitizers_opt.enabled()
      error('sanitizers=enabled but none are supported on @0@ / @1@'.format(host, cc_id))
    endif
  endif
elif is_release
  # --- Optimization / code layout (not a security trade-off) ---------------
  if is_msvc_like
    compile_args += ['/Oi', '/Gy']
    link_args += ['/OPT:REF', '/OPT:ICF']
  else
    compile_args += cpp.get_supported_arguments(
      '-fno-plt',
      '-fvisibility=hidden',
      '-fvisibility-inlines-hidden',
      '-ffunction-sections',
      '-fdata-sections',
    )
    if host in ['linux', 'windows']
      link_args += cpp.get_supported_link_arguments('-Wl,--gc-sections')
    endif
  endif

  # --- Hardening -----------------------------------------------------------
  if hardening
    if is_msvc_like
      compile_args += ['/guard:cf']
      link_args += ['/guard:cf']
      # (MSVC keeps /GS on by default; we no longer force /GS- when hardening is on)
    else
      compile_args += cpp.get_supported_arguments(
        '-U_FORTIFY_SOURCE',     # distros predefine it; avoid redefinition warnings
        '-D_FORTIFY_SOURCE=2',
        '-fstack-protector-strong',
        '-fstack-clash-protection',
        '-fcf-protection',
      )
      if host == 'linux'
        link_args += cpp.get_supported_link_arguments('-Wl,-z,relro', '-Wl,-z,now')
      endif
    endif
  elif is_msvc_like
    compile_args += ['/GS-']
  endif

  # --- LTO -----------------------------------------------------------------
  # If the user passed -Db_lto=true, Meson applies it itself: stay out of the way.
  if get_option('b_lto')
    lto_active = true
  elif not lto_opt.disabled()
    if is_msvc_like
      compile_args += ['/GL']
      link_args += ['/LTCG']
      lto_active = true
    else
      lto = cc_id == 'clang' ? '-flto=thin' : '-flto=auto'
      if cpp.has_argument(lto) and cpp.links('int main() { return 0; }', args: [lto], name: 'LTO')
        compile_args += [lto]
        link_args += [lto]
        lto_active = true
      elif lto_opt.enabled()
        error('lto=enabled but the toolchain cannot link with ' + lto)
      endif
    endif
  endif

  # --- Machine-specific tuning --------------------------------------------
  if native
    if is_msvc_like
      compile_args += ['/arch:AVX2']
    else
      compile_args += cpp.get_supported_arguments('-march=native')
    endif
  endif
endif

add_project_arguments(warning_args, platform_args, compile_args, language: 'cpp')
add_project_link_arguments(link_args, language: 'cpp')

# ---------------------------------------------------------------------------
# Sources (listed explicitly; meson does not glob on purpose)
# ---------------------------------------------------------------------------
sources = files(
  'src/main.cpp',
  'src/data/money.cpp',
  # 'src/logic/bank.cpp',  # add once logic/ is implemented
  'src/ui/login.cpp',
  'src/ui/menu.cpp',
  'src/ui/receipt.cpp',
  'src/util/io.cpp',
)

inc = include_directories('src')

atm_simulator = executable(
  'atm_simulator',
  sources,
  include_directories: inc,
  install: true,
  win_subsystem: 'console',
)

summary(
  {
    'Compiler': cpp.get_id() + ' ' + cpp.version(),
    'Host': host,
    'Build kind': build_kind,
    'Sanitizers': sanitizers_active,
    'Std lib checks': is_debug and stdlib_checks,
    'Hardening': hardening,
    'LTO': lto_active,
    'Native arch': is_release and native,
    'Extra warnings': extra_warnings,
    'Werror': get_option('werror'),
  },
  section: 'Configuration',
)
