# Source

The heFFTe source, headers, test support, benchmark, and LICENSE here were
copied from the local heFFTe checkout at commit
`4d8d4597b479d1e4709a2b1b4cd7d8922600045f`. `stock-config/heffte_config.h`
is the corresponding 2.4.1 CPU stock-backend configuration; other backends
are disabled. The runner builds `speed3d_c2c` and its heFFTe sources into
one LLVM module.
