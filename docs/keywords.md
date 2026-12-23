# Buttons, shortcuts and commands

**LearnHarness has no slash commands.** You never type `/something` in it. You click buttons, press keys or write plain English.

`/loop` is a command in Claude Code, the programming tool. It repeats a request on a timer. It does nothing in LearnHarness and you don't need it here.

For setup, see [instructions.md](instructions.md). For why the method works, see [learning.md](learning.md).

## Buttons you will see

| Button or box | What it does |
| --- | --- |
| **TEACH** | Start a lesson on something new |
| **PRACTICE** | Get problems on things you have met |
| **Pick nodes** | Choose ideas from your map for practice or cards |
| **I don't know** | Say you don't know, without guessing |
| **Confidence** | Slide to how sure you are |
| **Your thinking** | Type your reasoning, however messy |
| **Submit answer** | Send your answer to a question |
| **Thinking while reading** | Note what puzzles you as you read |
| **Check your understanding** | Open the question for the step you just read |
| **Why** | Show or hide the reasoning behind an answer |
| **PLAN** | Show the map of the current lesson |
| **Submit thinking** | Send your work on a practice problem |
| **Next problem** | Move on once a problem is finished |
| **Chains** | See your saved facts and reasoning as a list |
| **Extract files…** | Add your own notes to the map |
| **Extract** (right-click a session) | Save that lesson's ideas to the map |
| **Dictate** | Talk instead of type |
| Paperclip | Attach a file or picture |
| Model name, under the text box | Change which AI is teaching |
| **off**, **low**, **high** next to it | How hard the AI thinks. Higher is slower and costs more |
| **Flashcards** | Review cards (needs the plugin) |

## Keyboard shortcuts on a Mac

**Command** is the key with ⌘ next to the space bar.

| Keys | What happens |
| --- | --- |
| **Return** | Send |
| **Shift + Return** | New line without sending |
| **Command + N** | New session |
| **Command + comma** | Settings |
| **Command + D** | Start or stop dictation |
| **Command + J** | Ask a side question |
| **Command + G** | Show the knowledge graph |
| **Command + F** | Find |
| **Command + Shift + F** | Search your sessions |
| **Command + K** | Choose a model |
| **Shift + Tab** | Change how hard the AI thinks |
| **Command + B** | Show or hide the left sidebar |
| **Command + Shift + B** | Show or hide the right panel |
| **Command + W** | Close a tab in the right panel |
| **Command + T** | Show or hide your own thinking |
| **Command + Y** | Show or hide all the **Why** sections |
| **Esc** | Close a pop-up, stop dictation, or stop the AI's answer |
| **?** | Show the list of shortcuts (when you aren't typing) |
| **fn + F2** | Rename a session |

You can change most of these in **Settings → Keyboard**.

### While a question is on screen

| Keys | What happens |
| --- | --- |
| **1** to **9** | Choose an answer |
| **Up** and **Down** arrows | Move between answers |
| **Space** | Pick the answer you are on |
| **Left** and **Right** arrows | Change your confidence |
| **Tab** | Jump between your thinking and the answers |
| **Return** | Submit |

### Flashcards and code

| Keys | What happens |
| --- | --- |
| **Space** | Show the card's answer |
| **1**, **2**, **3**, **4** | Again, Hard, Good, Easy |
| **Command + Return** | Submit your code |

## Things you can say

These are ordinary sentences, not magic words. Say it your own way.

| Say | When |
| --- | --- |
| `I don't know` | You have no idea. This is useful information |
| `I already know this` | The plan or a step is too easy |
| `Explain that another way` | The explanation didn't land |
| `Show me a picture` | It is something with a shape, like memory |
| `Make me a demo` | You want something you can poke at |
| `Check that with research` | Something sounds wrong |
| `I'm stuck` | You want a small hint in practice |
| `Give me code to write` | You want to type C++, with Coding questions on |

## Terminal commands used in the guide

| Command | What it does |
| --- | --- |
| `xcode-select --install` | Installs Apple's C++ compiler |
| `clang++ --version` | Shows that the compiler is there |
| `clang++ -std=c++20 -Wall -Wextra file.cpp -o app && ./app` | Builds your program with warnings on, then runs it |
| `-g -fsanitize=address` | Added to the line above, catches memory mistakes |
| `cd folder` | Moves into a folder |
| `mkdir -p folder` | Makes a folder |
| `curl -fsSL https://claude.ai/install.sh \| bash` | Installs Claude Code |
| `claude` | Starts Claude Code, to sign in |
| `/exit` | Leaves Claude Code |
| `bash setup-learnharness.sh` | Installs LearnHarness with one script |

## Commands from your old pi setup

These work only inside `pi`, in this repository's setup. LearnHarness does not understand them.

| Command | What it does | Closest thing in LearnHarness |
| --- | --- | --- |
| `/teach` | Teach a topic | **TEACH** |
| `/plan` | Make a learning plan | The plan shown in each lesson |
| `/cheatsheet` | Shrink reading notes into a cheatsheet | Nothing |
| `/checkpoint` | End-of-chapter quiz that schedules a review | Checks and **PRACTICE**, with no review date |
| `/recall` | Recall from memory | **PRACTICE** or **Flashcards** |
| `/gaps` | Report your weak spots | Nothing |
| `/due` | Show what needs review | **Flashcards**, for cards only |
| `/learn` | Show what is due and your weakest ideas | Nothing |
| `/learn-init` | Make the folders in your vault | Not needed |
| `/log` | Copy the session into an Obsidian note | Right-click a session, then **Export as Markdown** |
| `/skill:verify` | Check a note's claims | Ask it to `check that with research` |
