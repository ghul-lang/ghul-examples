# SQLite from ghūl

This program stores each kind of value in an SQLite database and reads it back.
It uses the [ghul-sqlite](https://github.com/ghul-lang/ghul-sqlite) library,
whose [README](https://github.com/ghul-lang/ghul-sqlite#readme) describes
everything you can do with it.

`main.ghul` is the program, and `run.expected` is what it prints.
The library is a dependency in `ghul-project.json`, so the `ghul` command
fetches it when you build.

## running it

Install the `ghul` command. You also need `libsqlite3.so.0` to run the native
program (`libsqlite3-0` on Debian and Ubuntu), and Node.js 24 or later to run
the WebAssembly one:

```sh
ghul run --target native  # a native executable
ghul run --target wasm    # WebAssembly, under Node.js
./run-all.sh              # both, compared with run.expected
```

To link a native program against the system's SQLite, set
`"link-mode": "dynamic"` in its `ghul-project.json`, as in this one. You need
SQLite's runtime package to build the program, but you don't need its
development package or a C compiler.

## continuous integration

CI builds and runs the native program, and compares what it prints with
`run.expected`. It doesn't run the WebAssembly one, so run `./run-all.sh` after
you change something.
