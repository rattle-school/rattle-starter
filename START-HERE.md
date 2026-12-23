# Start here

You have a small Rattle program and everything it needs. In the next few minutes you will prove it, break it and change it.

## 1. Let the first proof finish

It has already started in the terminal below. The first time takes about eight minutes, because Rattle also proves its own library. After that, a change takes seconds. If you see a warning about high CPU use, ignore it.

While you wait, open [src/main.rt](src/main.rt). The function `max` returns the larger of two numbers. The line that starts with `ensures` is its promise: the result is at least `x`, at least `y`, and is one of the two.

It is done when the terminal says:

```text
Proved, then run. The program answered 7.
```

Nothing running? Type `./try.sh` in the terminal and press Enter.

## 2. Break it

In [src/main.rt](src/main.rt), find this line in `max`:

```rattle
if x < y { y } else { x }
```

Swap the two answers, so that it returns the smaller number:

```rattle
if x < y { x } else { y }
```

Then click into the terminal, which also saves the file, and run:

```bash
./try.sh
```

Rattle refuses, and nothing runs. Look for `the goal does not follow` in its answer. Below it are numbers that break the promise.

**Now put the line back** and run `./try.sh` again. It should be proved.

## 3. Change it

In `main`, change `max(3, 7)` to `max(3, 9)` and run `./try.sh`.

It is refused again, although `max` is right. Can you see why, and fix it?

<details>
<summary>Show the answer</summary>

`main` still promises that its result is 7. Change `result ≡ 7` to `result ≡ 9`, and the program is proved and answers 9.

</details>

## Next

- [Lesson 1](https://rattle.school/lesson/): why a function can pass its tests and still be wrong.
- [The playground](https://play.rattle.school/): more exercises, with hints.
- [README.md](README.md): what each file is for.

**Finished for today?** Closing the tab doesn't stop this machine. On [github.com/codespaces](https://github.com/codespaces), press **…** next to it, then **Stop codespace**.
