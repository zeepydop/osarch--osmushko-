# Lab 8 — Bandit 0–12, and my first bash script
Pair: Osmushko Diana · Date: 14.12.26

## Levels
| Level | Command | Reasoning (one sentence) |
| :--- | :--- | :--- |
| 0 -> 1 | `cat readme` | The level goal states the password is in a file named `readme` in the home directory, and `cat` prints its contents. |
| 1 -> 2 | `cat ./-` | Because a standalone `-` is interpreted by `cat` as standard input, prefixing it with `./` forces the shell to treat it as a file path. |
| 2 -> 3 | `cat "./--spaces in this filename--"` | Wrapping the filename in quotes prevents the shell from splitting on spaces, and `./` prevents the leading dashes from being read as options. |
| 3 -> 4 | `cat inhere/...Hiding-From-You` | Running `ls -la inhere` revealed a hidden dot-file inside the `inhere` directory, which `cat` then displayed. |
| 4 -> 5 | `file inhere/*` then `cat inhere/-file07` | Using `file` on all items in `inhere` identified the only ASCII text file among binary data files so it could be safely printed. |
| 5 -> 6 | `find inhere -type f -size 1033c ! -executable` | Filtering `inhere` with `find` for a regular, non-executable file of exactly 1033 bytes isolated the single matching file. |
| 6 -> 7 | `find / -user bandit7 -group bandit6 -size 33c 2>/dev/null` | Searching the root filesystem for a 33-byte file owned by `bandit7` and group `bandit6` while redirecting permission errors to `/dev/null` located the file. |
| 7 -> 8 | `grep "millionth" data.txt` | Since `data.txt` contains thousands of lines, `grep` filtered directly for the line containing the keyword `millionth`. |
| 8 -> 9 | `sort data.txt \| uniq -u` | Sorting `data.txt` groups identical lines together so `uniq -u` can isolate the single line that occurs only once. |
| 9 -> 10 | `strings data.txt \| grep "==="` | Extracting readable text from the binary file with `strings` and filtering for `===` revealed the human-readable password line. |
| 10 -> 11 | `base64 -d data.txt` | The goal specifies the data is Base64 encoded, so passing `-d` to `base64` decoded it back into plain text. |
| 11 -> 12 | `tr 'A-Za-z' 'N-ZA-Mn-za-m' < data.txt` | Applying a 13-character letter rotation with `tr` reversed the ROT13 cipher described in the level goal. |
| 12 -> 13 | `xxd -r data.txt > data.bin` + `file` + `gunzip`/`bunzip2`/`tar -xf` | Reversing the hexdump with `xxd -r` inside a `mktemp -d` directory and checking types with `file` allowed unpacking the nested gzip, bzip2, and tar layers. |

## The script
`scripts/bandit.sh` automates connecting to any OverTheWire Bandit level from 0 to 12. It is called with a single level number argument, such as `./scripts/bandit.sh 5`.

The script performs three validation checks before running `ssh`:
1. Argument count `$# -ne 1`: Ensures the user passed exactly one argument and prevents empty or multi-argument invocations.
2. Numeric format `^[0-9]+$`: Confirms the input contains only digits so non-numeric strings cannot form an invalid username.
3. Range check `0–12`: Verifies the level falls within the range completed in this lab.

All error messages are sent to standard error `>&2` with exit code `1`. This script replaces manually retyping `ssh banditN@bandit.labs.overthewire.org -p 2220` across all 12 transitions in the table above.

## What did not work the first time
On Level 12, I initially tried copying `data.txt` without specifying a destination directory `cp ~/data.txt`, which failed with `missing destination file operand`. Adding `.` to `cp ~/data.txt .` copied the file into the temporary directory properly.

## Evidence
- [evidence/script-run-level-5.txt](evidence/script-run-level-5.txt) — the script connecting as bandit5
- [evidence/script-run-no-argument.txt](evidence/script-run-no-argument.txt) — the refusal and its exit code
- [evidence/shellcheck-clean.txt](evidence/shellcheck-clean.txt) — ShellCheck with no findings
