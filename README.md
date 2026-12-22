# rattle-starter

[![Check the proofs](https://github.com/rattle-school/rattle-starter/actions/workflows/check.yml/badge.svg)](https://github.com/rattle-school/rattle-starter/actions/workflows/check.yml)

A small [Rattle](https://github.com/anthropics/rattle) project to copy: one function, one promise, and a proof that it always keeps it. No 4–6 hour compiler build.

From [Rattle School](https://rattle.school/), an independent project. Not made or endorsed by Anthropic. Our [download guide](https://rattle.school/download/) explains every step below.

## What you need

- x86-64 Linux with AVX2, 16 GB of memory, 10 GB of free disk and an internet connection. No such machine? [Open this project in GitHub Codespaces](#in-your-browser-with-github-codespaces), or try [the playground](https://play.rattle.school/).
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

The last line should be `7`, the program's answer. The first build also proves Rattle's own library, which took five to seven minutes in our tests. After that, a change takes seconds.

`setup.sh` downloads [our free, unofficial build](https://github.com/rattle-school/rattle-toolchain) of Rattle into `toolchain/`, and stops if its hash is wrong.

## In your browser, with GitHub Codespaces

[![Open in GitHub Codespaces](https://github.com/codespaces/badge.svg)](https://codespaces.new/rattle-school/rattle-starter?quickstart=1)

This makes your own copy of the project on a Linux machine at GitHub, under your GitHub account. The tools and the compiler install themselves, which took under two minutes in our test. If the editor asks whether you trust the authors, it needs a yes to open the terminal. Then run this there:

```bash
bazel build //:first && bazel-bin/first; echo $?
```

The first time took eight minutes in our test. A warning about high CPU use is normal while it runs.

**What it costs:** Rattle needs the 4-core machine. A free personal account includes 120 core hours a month, so about 30 hours on it, and 15 GB-months of storage. One codespace takes about 8 GB. Without a payment method, GitHub stops you at the limit. With one, it can charge you for more. [GitHub's prices](https://docs.github.com/en/billing/concepts/product-billing/github-codespaces) (checked in December 2026).

**Stop it when you finish.** Closing the tab doesn't. On [github.com/codespaces](https://github.com/codespaces), press **…** next to it, then **Stop codespace**. If you forget, GitHub stops it after 30 minutes without activity, unless you changed that setting. A stopped codespace still uses storage, so delete it when you no longer need it.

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

## Learn more

- [Lesson 1](https://rattle.school/lesson/): why a function can pass its tests and still be wrong.
- [Playground](https://play.rattle.school/): exercises with hints, in your browser.
- [What is Rattle?](https://rattle.school/what-is-rattle/) and [Rattle vs Rust](https://rattle.school/rattle-vs-rust/).
- [Anthropic's language guide](https://github.com/anthropics/rattle/blob/main/rattle/docs/GUIDE.md).

## If it doesn't work

- **`setup.sh` stops:** its message says what is missing or wrong.
- **The first build is killed:** it probably ran out of memory. Close other programs and run it again.
- **Windows:** WSL 2 should work, but we haven't tried it.
- **Anything else:** [open an issue](https://github.com/rattle-school/rattle-starter/issues) with the last lines of the output.

## Keep in mind

Rattle is an unmaintained, unaudited research preview. Don't use it in production, and only check code you trust.

## License

The files in this repository are under the [Apache License 2.0](LICENSE), copyright 2026 Rattle School. You can copy and change them, including for your own projects.

The compiler isn't part of this repository. `setup.sh` downloads it from [rattle-toolchain](https://github.com/rattle-school/rattle-toolchain), and its own licenses come with it in `toolchain/`. Rattle is copyright Anthropic, under the Apache License 2.0. See [NOTICE](NOTICE).
