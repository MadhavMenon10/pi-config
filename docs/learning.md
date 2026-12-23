# Why you learn this way

A clear explanation feels like learning, and often it isn't. You nod along on Monday, and on Friday you can't write the code. Most of this setup exists to stop that.

I know of no study showing that LearnHarness helps people learn faster than other tools. Some ideas inside it have good research behind them. Others are bets by the person who built it. This page tells you which is which.

For setup, see [instructions.md](instructions.md).

## The goal

You want the most real understanding you can get for the effort you put in.

That does not mean less effort. Working hard on the idea itself is where the learning happens. What the app tries to remove is the other work: deciding what to read, finding it, working out what order to study it in, and checking whether it is right. The AI does that, so your effort goes into pointers and page tables.

## Understanding something and being able to use it

Say you follow a lesson on dangling pointers and it all makes sense. A week later you keep a pointer to the first item of a `std::vector`, call `push_back`, and use the pointer. You understood the rule, but nothing in that moment made you think of it.

The thing that makes an idea come to mind is called a **cue**. Right after a lesson, the only cue you have is the lesson itself. You need more, such as seeing `push_back` near a saved pointer and feeling suspicious.

So there are two jobs:

1. **Teaching** puts an idea in your head.
2. **Practice** makes it come to mind in places you haven't seen it before.

## What happens in a lesson

### It finds out what you know

The lesson opens with questions. A step is boring if you already know it and impossible if you are missing something underneath it, so the tutor has to know where you stand. The questions get narrower until it finds the edge.

### It draws a plan

The tutor works out a short route from what you know to what you want and shows it to you as a map. You can cut parts you know and add parts it missed.

### You guess before you are told

Each step starts with a **Prediction**. Trying to answer before you know the answer helps you remember it, even when your guess is wrong. Researchers call this pretesting. A 2009 study by Richland, Kornell and Kao found it helped students who read a text afterwards.

### It teaches one step

The app aims for each new fact to feel obviously true, because it follows from something you already accept by one step of reasoning. If you get lost, you know which step did it.

### It checks

After each step there is a question. Pulling an answer out of your head strengthens memory more than reading it again (Roediger and Karpicke, 2006). The check also catches a wrong idea before anything gets built on top of it.

### You type what you are thinking

Two people can give the same wrong answer for different reasons. "Wrong" tells the tutor little. "I thought the reference was a copy" tells it exactly what to fix.

Saying your reasoning helps you too. Chi and colleagues found in 1989 that stronger students tended to explain worked examples to themselves as they read.

The **Confidence** slider adds how sure you were. A wrong answer you felt 90% sure of is worth more attention than a wild guess.

## The map of your understanding

The app saves facts from your lessons and the reasoning that links them, and draws them as a graph. It does this by itself in long lessons, or when you click **Extract**. Arrows point from a reason to what follows from it. Later lessons can use the map to skip what you have covered and to connect new ideas to old ones.

The map shows what has been **covered**, in lessons or in notes you imported. It does not show how well you know it. A dot on the graph is not a passed test.

## What happens in practice

Practice gives you a stream of problems built from ideas you have already met.

- **You aren't told which idea to use.** Choosing it is the skill being trained.
- **Topics are mixed.** A block of ten pointer questions lets you coast, because you know the answer is about pointers. Mixing is called interleaving. Rohrer and Taylor (2007) found it felt harder and gave better scores on a later test in maths.
- **Problems change.** The tutor can combine more ideas, or dress an idea up so it looks unfamiliar.
- **Hints are small.** It nudges you toward the answer before it shows it.
- **It should feel hard but possible.** The app's instructions aim for about 85% success each time you have to recall something. Treat that number as a design choice. The best known research behind a figure like it is mostly about computer learning models (Wilson and others, 2019), not people learning C++.

Robert Bjork's name for this is "desirable difficulties": some things that make study feel slower make it stick better.

## Spaced repetition

Yes, but **only through the Flashcards plugin**, which you have to switch on.

You forget most new things quickly. If you recall something just as it is fading, it lasts longer the next time. So reviews get further apart: minutes at first, then days, then weeks. This is one of the best supported findings about memory (Cepeda and others, 2006).

The plugin uses a scheduling method called FSRS-6. You rate each card **Again**, **Hard**, **Good** or **Easy**, and it picks the next date, aiming for you to remember about 9 cards in 10. You mark yourself, so if you press **Good** on a card you half remembered, the schedule will be wrong.

Lessons and practice sessions are not scheduled for you, and nothing reminds you to come back.

## Pictures, hands and voice

- **Pictures: yes.** The plan map, the knowledge graph, diagrams, interactive demos and figures from your PDFs. Memory layouts, page tables and process trees are much easier to follow as drawings.
- **Hands: only a little.** You type code, and you can sketch in the Drawing Pad. There is nothing physical to move around.
- **Voice: for you, not the app.** You can talk instead of typing. I found no feature that reads lessons aloud.

You may have heard that each person has a "learning style", such as visual or tactile, and learns best when taught that way. A 2008 review by Pashler, McDaniel, Rohrer and Bjork found no good evidence for it. Use a picture when the **subject** has a shape, whoever is learning it.

## Every method at a glance

| Method | Used? | Where | What it is for |
| --- | --- | --- | --- |
| Finding your starting point | Yes | Start of a lesson | No wasted or impossible steps |
| Guessing first (pretesting) | Yes | Prediction | Primes you for the answer |
| One small step at a time | Yes | Teaching | You can tell where you got lost |
| Quizzing (retrieval practice) | Yes | Checks, practice, cards | Makes memories stronger |
| Explaining your thinking | Yes | Thinking boxes | Helps you, and informs the tutor |
| Mixing topics (interleaving) | Yes | Practice | Teaches you which idea fits |
| Spaced repetition | Only with the plugin | Flashcards | Slows forgetting |
| Pictures and demos | Yes | Lessons | Shows structure |
| Hands-on work | Partly | Code editor, Drawing Pad | You learn C++ by writing C++ |
| Matching a "learning style" | No | Nowhere | Not supported by evidence |

## What to watch out for

1. **The AI can be wrong.** It can send a second AI to check facts, which helps but does not guarantee anything. For C++, compile and run it. For operating systems, check against a book such as *Operating Systems: Three Easy Pieces*, which is free online at [ostep.org](https://ostep.org).
2. **"That's obvious" can fool you.** The app's design notes say a connected idea stays in your head because of its links, not through repetition. I wouldn't rely on that. Connections help, and you will still forget ideas you never use. Do the practice and the cards.
3. **There is no report of your weak spots.** Your old pi setup has one (`/gaps`). LearnHarness does not.
4. **It costs money** each time the AI answers, or uses up your plan's limits.

## Sources

- Bjork, R. A. (1994). Memory and metamemory considerations in the training of human beings.
- Cepeda, N. J., and others (2006). Distributed practice in verbal recall tasks. *Psychological Bulletin*.
- Chi, M. T. H., and others (1989). Self-explanations: how students study and use examples in learning to solve problems. *Cognitive Science*.
- Pashler, H., McDaniel, M., Rohrer, D., and Bjork, R. (2008). Learning styles: concepts and evidence. *Psychological Science in the Public Interest*.
- Richland, L. E., Kornell, N., and Kao, L. S. (2009). The pretesting effect. *Journal of Experimental Psychology: Applied*.
- Roediger, H. L., and Karpicke, J. D. (2006). Test-enhanced learning. *Psychological Science*.
- Rohrer, D., and Taylor, K. (2007). The shuffling of mathematics problems improves learning. *Instructional Science*.
- Wilson, R. C., and others (2019). The eighty five percent rule for optimal learning. *Nature Communications*.
- [LearnHarness's own teaching notes](https://github.com/amosblomqvist/learnharness/blob/main/docs/teaching-methodology.md).
