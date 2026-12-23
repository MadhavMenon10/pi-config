# Set up LearnHarness and learn C++ and operating systems

LearnHarness is an app that teaches you by asking you questions. You say what you want to learn, it works out what you already know, and then it teaches you one small step at a time.

This page takes you from nothing to your first lesson on an M1 MacBook Air. Do the steps in order. Each step is one thing.

Two words come up a lot. **Terminal** is an app on your Mac where you type commands. A **model** is the AI that does the teaching. The LearnHarness app is free, but the model usually costs money.

Related pages: [why this works](learning.md) and [buttons, shortcuts and commands](keywords.md). You don't need either one to get set up.

## Before you start

1. Click the Apple menu in the top left corner of your screen, then **About This Mac**. Find the macOS version. It must be 13 or higher.
2. If it is lower than 13, open **System Preferences**, click **Software Update**, install the update, and come back here.
3. Make sure you have an internet connection and about 2 GB of free space.
4. Have one of these ready: a Claude Pro or Max plan, a paid ChatGPT plan, or an API key from an AI company.

## Install

5. Open Terminal. Hold **Command** and press **Space**, type `Terminal`, then press **Return**. To paste into the window that opens, press **Command + V** and then **Return**.

    If you already have the `pi-config` folder on your Mac, [steps 81 to 83](#shortcut-install-with-one-script) can do steps 6 to 11 for you.

6. Install Apple's C++ compiler. A compiler turns the code you write into a program the Mac can run. Paste this:

    ```bash
    xcode-select --install
    ```

7. A small window pops up. Click **Install**, then **Agree**, and wait for it to finish. If Terminal says the tools are already installed, go to the next step.
8. Check that it worked:

    ```bash
    clang++ --version
    ```

    You should see a line that starts with `Apple clang version`.

9. Download LearnHarness by clicking this link: [LearnHarness 0.9.3 for Apple Silicon](https://github.com/amosblomqvist/learnharness/releases/download/v0.9.3/LearnHarness-0.9.3-arm64.dmg). It is about 190 MB.
10. Open your **Downloads** folder and double-click the file. A window opens with the LearnHarness icon next to an Applications folder. Drag the icon onto the folder.
11. Open your **Applications** folder and double-click **LearnHarness**. If your Mac asks whether to open an app downloaded from the internet, click **Open**.

You should see this. The **Flashcards** button on the left shows up later, at step 28.

![The LearnHarness home screen](images/home.png)

## Connect an AI

12. Pick **one** of the three choices below. Do only that one, then go to step 22.

### Choice A: you pay for Claude (Pro or Max)

LearnHarness reaches your Claude plan through a second program called Claude Code. The free Claude plan does not include it.

13. In Terminal, install Claude Code. It shows nothing while it downloads, so wait for the prompt to come back.

    ```bash
    curl -fsSL https://claude.ai/install.sh | bash
    ```

14. Quit Terminal, open it again, and check the version. You need 2.1.259 or newer.

    ```bash
    claude --version
    ```

15. Sign in. Your web browser opens; follow what it says. When you are done, type `/exit` in Terminal and press Return.

    ```bash
    claude
    ```

16. In LearnHarness, press **Command + comma** to open Settings, then click **Providers**.
17. Under **External CLI**, switch on **Claude Code**. A version number appears. If it says **Not found**, click **Check again**.

Claude Code decides how you are billed, so look at your usage page on Anthropic's site after the first lesson. LearnHarness's own documentation says this route has not been certified against any AI company's rules. If that bothers you, use choice C.

Now go to step 22.

### Choice B: you pay for ChatGPT

18. In LearnHarness, press **Command + comma**, then click **Providers**.
19. Under **Subscriptions**, click **Connect** next to ChatGPT and sign in. Then go to step 22.

### Choice C: you use an API key

An API key is a long password that lets an app use an AI model. You pay for what you use.

20. Make a key on your provider's website, for example [console.anthropic.com](https://console.anthropic.com) or [platform.openai.com/api-keys](https://platform.openai.com/api-keys). While you are there, set a monthly spending limit.
21. In LearnHarness, press **Command + comma**, click **Providers**, then **+ Add a provider**. Choose your company and paste the key.

## Choose your three models

22. Open Settings with **Command + comma** (or the **Settings** button at the bottom left) and click **Agent**. Under **Models** there are three rows. Each row has a box for the model and a box for how hard it thinks. Fill in all three like this. (If a window called **Set up your models** appears instead, fill in the same three and click **Save models**.)

| Row | What it does | If you use Claude | If you use something else |
| --- | --- | --- | --- |
| Strong | Teaches you | Claude Opus, high | The best model you can afford |
| Cheap | Looks things up, builds demos, marks your work | Claude Sonnet, medium | A smaller, faster model |
| Vision | Draws pictures and reads PDFs | Claude Sonnet, medium | A model that can read images |

The "Cheap" model marks your answers, so don't pick the weakest one you can find.

23. Close Settings with the **✕** button.

## Switch on the extras

24. Open Settings again and click **Core plugins**. A plugin is an extra feature that starts out switched off.
25. Switch on **Flashcards**. These bring ideas back days later so you don't forget them.
26. Switch on **Coding questions**. This lets you write and run C++ inside the app.
27. Switch on **Drawing Pad**. This lets you sketch with your trackpad, which helps with pictures of memory.
28. Close Settings. **Flashcards** now appears on the left.

Read this before you use Coding questions. It runs code on your Mac with nothing walling it off, including test code that the AI wrote. Don't feed the app files from people you don't trust. If that worries you, leave it switched off and run code yourself (steps 54 to 58).

29. Make a folder for your study files. In Terminal:

    ```bash
    mkdir -p ~/Documents/Study/cpp
    ```

30. In Settings, click **Agent** and scroll to **File access**. Switch on **Restrict to listed folders**, type `~/Documents/Study` in the box, and click **Add folder**. Now the tutor can only open files in that folder. This does not limit code run by Coding questions.
31. Optional, for talking instead of typing: in Settings, click **Providers**, and under **Dictation** choose **Parakeet (on-device)**, then click **Download**. It is about 670 MB, free, and runs on your Mac. Afterwards press **Command + D** to start and stop talking. Click **Allow** when your Mac asks about the microphone.
32. Optional, for web searches: get a key from [tavily.com](https://tavily.com), then paste it under **Settings → Providers → Search**.

## Your first lesson

33. On the home screen, check that **TEACH** is highlighted under the text box.
34. Paste this into the box and press **Return**. Change the last two sentences so they are true for you.

    ```text
    Teach me how C++ pointers and references work. Start from what a memory address is and finish with why a dangling pointer breaks. I can write loops and functions. I am learning C++ so I can study operating systems.
    ```

35. Questions appear. They are there to find where to start, so wrong answers are fine. Click an answer, or click **I don't know**.
36. Drag the **Confidence** slider to how sure you are.
37. Type what is going on in your head in **Your thinking**, then click **Submit answer**.

![A question with answer choices, a confidence slider and a box for your thinking](images/question.png)

The thinking box tells the tutor more than your answer does, and it can be messy. For example: "I think & means address, but I've also seen it next to a function's inputs and that confuses me."

38. The tutor shows a **plan**, which is a small map from what you know to what you want. If it teaches something you already know, or skips something you want, say so. Otherwise type `looks good`.
39. A **Prediction** question appears. Guess the next idea before you are taught it.
40. Read the explanation. Type anything that puzzles you in **Thinking while reading**.
41. Click **Check your understanding** and answer.

![The box for thinking while reading, above the Check your understanding button](images/check.png)

42. Steps 39 to 41 repeat until you reach your goal. You can stop whenever you like; the lesson is saved in the list on the left.
43. Save the lesson's ideas to your map. Right-click the lesson in that list (on a trackpad, click with two fingers) and click **Extract**. If it says **fully extracted**, the app has already done it. Practice and flashcards choose from this map.

If you want to ask something without sending the lesson off course, press **Command + J**.

## Practice, the next day

Following an explanation and remembering it when you need it are different skills. Practice builds the second one, so do it at least a day after the lesson.

44. Click **PRACTICE**.
45. Click **Pick nodes** and tick some ideas from your lesson. A "node" is one idea. Or skip this and type what you want:

    ```text
    Practice C++ pointers and references. Include what happens when a std::vector grows. Give me some code to read and some code to write.
    ```

46. Work the problem in **Your thinking** and click **Submit thinking**. You can send half an idea.
47. If you are stuck, type `I'm stuck`. You get a small hint.
48. For a coding problem, type your C++ in the editor and press **Command + Return** to submit it. The app runs it against tests. You can fix your code and submit again.
49. When a problem is finished, click **Next problem**.

You can also paste in a problem from a book or a class and ask to work on it.

## Flashcards, every study day

50. Click **Flashcards** on the left.
51. Click **Pick nodes**, tick the ideas you want to keep, then click **Generate**. The AI writes the cards. Read them once and fix any that are wrong.
52. Click **Review all**. Answer each card in your head or out loud, then press **Space** to see the answer.
53. Press **1** (I forgot), **2** (hard), **3** (good) or **4** (easy). Be honest, because this decides when the card comes back.

The app will not remind you. Set a daily reminder on your phone.

## Write and run code yourself

Do this often. A tutor can be wrong about C++, and running the code is how you check.

54. In Terminal, move into your study folder:

    ```bash
    cd ~/Documents/Study/cpp
    ```

55. Make your first program by pasting this whole block:

    ```bash
    cat > hello.cpp <<'EOF'
    #include <iostream>
    #include <vector>

    int main() {
        std::vector<int> values = {3, 1, 4};
        int total = 0;
        for (std::size_t i = 0; i < values.size(); i++) {
            total += values[i];
        }
        std::cout << total << '\n';
        return 0;
    }
    EOF
    ```

56. Build it and run it. You should see `8`.

    ```bash
    clang++ -std=c++20 -Wall -Wextra hello.cpp -o hello && ./hello
    ```

57. Now an operating system idea. This program makes a copy of itself, called a child process. Guess what it prints, and in what order, before you run it.

    ```bash
    cat > processes.cpp <<'EOF'
    #include <iostream>
    #include <sys/wait.h>
    #include <unistd.h>

    int main() {
        pid_t child_pid = fork();
        if (child_pid < 0) {
            return 1;
        }
        if (child_pid == 0) {
            std::cout << "child\n";
            return 0;
        }
        waitpid(child_pid, nullptr, 0);
        std::cout << "parent\n";
        return 0;
    }
    EOF
    ```

    ```bash
    clang++ -std=c++20 -Wall -Wextra processes.cpp -o processes && ./processes
    ```

58. The third program has a memory bug. Guess what it prints.

    ```bash
    cat > dangle.cpp <<'EOF'
    #include <iostream>
    #include <vector>

    int main() {
        std::vector<int> values = {1, 2, 3};
        int* first = &values[0];
        values.push_back(4);
        std::cout << *first << '\n';
        return 0;
    }
    EOF
    ```

    Run it with AddressSanitizer, a tool that catches bad memory use. Read the first few lines of its complaint, then ask the tutor why it happened.

    ```bash
    clang++ -std=c++20 -g -fsanitize=address dangle.cpp -o dangle && ./dangle
    ```

A warning about operating systems on a Mac: macOS and Linux share a lot (`fork`, pipes, threads), but Linux-only things such as `epoll`, `futex` and the `/proc` folder don't exist on your Mac. Many courses assume Linux. Tell the tutor you are on macOS on Apple Silicon.

## What to learn, in order

Here is a path you can follow. Each line is something to paste into a **TEACH** session. Do one lesson at a time and practice it before moving on.

59. `Teach me values, memory addresses, pointers and references in C++.`
60. `Teach me what a process is, and how fork and exec work. I am on macOS.`
61. `Teach me the stack, the heap and how long C++ objects live.`
62. `Teach me virtual memory and page tables.`
63. `Teach me RAII and std::unique_ptr.`
64. `Teach me system calls and file descriptors.`
65. `Teach me how std::vector works inside and why it moves its elements.`
66. `Teach me pipes and how a shell connects two programs.`
67. `Teach me copy and move in C++ classes.`
68. `Teach me threads, data races and mutexes, using C++ on macOS.`
69. `Teach me how an operating system decides which process runs next.`

## A normal study day

70. Review your flashcards.
71. Do one lesson, or one practice session on an earlier lesson.
72. Write or change one small program.

## Bring over your old notes

73. Click **Extract files…** at the top of the home screen, then **Folder**, and choose your Obsidian `Learning/Cheatsheets` folder. The app reads the notes and adds their ideas to your map. This uses your model, so it costs something.

Keep your old pi setup as well. It can tell you which concepts you keep getting wrong (`/gaps`) and what is due for review, and LearnHarness does neither across lessons. See [keywords.md](keywords.md).

## If something goes wrong

74. **Claude Code says Not found.** Run `claude --version` in Terminal. If that works, quit LearnHarness, open it again, and click **Check again**.
75. **The app won't open.** Check your macOS version (step 1), then download it again.
76. **There is no Flashcards button.** Go back to step 24.
77. **A code question says "Could not run tests".** Run step 6 again.
78. **The microphone does nothing.** Open your Mac's settings, go to **Privacy & Security**, then **Microphone**, and switch on LearnHarness.
79. **It costs too much.** Set the **Strong** row to a cheaper model (step 22).
80. **You want a backup.** Quit LearnHarness, then run:

    ```bash
    cp -R "$HOME/Library/Application Support/LearnHarness/data" ~/Documents/learnharness-backup
    ```

## Where your stuff lives

Your lessons and keys are stored on your Mac, in `~/Library/Application Support/LearnHarness`. Keys are saved as plain text, so don't share that folder. What you type, and files the tutor opens, are sent to your AI provider.

These instructions match LearnHarness version 0.9.3. The app can update itself from **Settings → General**, and newer versions may move things around.

## Shortcut: install with one script

If the `pi-config` folder is already on your Mac, one script can do steps 6 to 11 for you. It also checks that the download is the right file.

81. Go into the folder. Change the path if yours is somewhere else.

    ```bash
    cd ~/pi-config
    ```

82. Get the newest files.

    ```bash
    git pull
    ```

    If there is no file called `setup-learnharness.sh` after this, it has not been merged into your main branch yet. Switch to the branch that has it:

    ```bash
    git fetch origin claude/gracious-curie-h7t8g1
    ```

    ```bash
    git checkout claude/gracious-curie-h7t8g1
    ```

83. Run the script.

    ```bash
    bash setup-learnharness.sh
    ```

    If something goes wrong it prints a line starting with `STOPPED` that says what to do. When it finishes, carry on from step 12.
