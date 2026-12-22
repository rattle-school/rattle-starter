# rattle-starter

A small [Rattle](https://github.com/anthropics/rattle) project to copy: one function, one promise, and a proof that it always keeps it. No 4–6 hour compiler build.

From [Rattle School](https://rattle.school/), an independent project. Not made or endorsed by Anthropic.

## What you need

- x86-64 Linux with AVX2, 16 GB of memory, 10 GB of free disk and an internet connection. No such machine? [The playground](https://play.rattle.school/) runs in your browser.
- GCC, Git, curl, Python 3 and Bazel 9.3.1. On Debian or Ubuntu:

```bash
sudo apt-get update
sudo apt-get install gcc libc6-dev git curl python3
curl -fLo bazel https://releases.bazel.build/9.3.1/release/bazel-9.3.1-linux-x86_64
echo "7f775b54bbec487efaf0f49ccda1d2ed02cd34f582edfdd6aeeec76e39ef585c  bazel" | sha256sum -c -
sudo install bazel /usr/local/bin/bazel
```

## Start

```bash
git clone https://github.com/rattle-school/rattle-starter.git
cd rattle-starter
./setup.sh
bazel build //:first && bazel-bin/first; echo $?
```

The last line should be `7`, the program's answer. The first build also proves Rattle's own library, which took about five minutes in our test. After that, a change takes seconds.

`setup.sh` downloads the free, unofficial [rattle-tools](https://github.com/rattle-tools/rattle-toolchain) build into `toolchain/`. It stops unless the compiler inside is identical to the one Rattle School built from Anthropic's source.

## Break it

In `src/main.rt`, swap the branches so that `max` returns the smaller number:

```rattle
if x < y { x } else { y }
```

Run the last command again. The build fails, nothing runs, and Rattle shows inputs that break the promise.

## Make it yours

| File | What it is |
|---|---|
| `src/main.rt` | The program. The `ensures` lines are its promises. |
| `proofs/Lib.antt` | Asks Rattle to look for the proofs itself. |
| `BUILD.bazel` | Names the program, `first`. |
| `MODULE.bazel` | Tells Bazel where the compiler is. |

To start your own project, press **Use this template** on GitHub. Your copy checks its proofs on every push.

New to contracts? Start with [Lesson 1](https://rattle.school/lesson/).

## Keep in mind

Rattle is an unmaintained, unaudited research preview. Don't use it in production, and only check code you trust.

[Apache License 2.0](LICENSE)
