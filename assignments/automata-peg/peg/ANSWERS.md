# Task 3: answers

Answer in a few sentences each, in your own words.

1. Is the set of valid command lines a regular language? Argue why or why not. If it is, why is a PEG still a good tool for this task?

   Answer:Yes regular. The parts of a command go in order and there is no nesting like brackets inside brackets, so a finite automaton is enough.PEG is still more practical  the rules are short, each has  name, and it builds the result directly.

2. `add Pay rent due 2026-02-31` parses, but there is no 31 February. Is that a problem of syntax or of semantics? Where would you check it, and why not in the grammar?

   Answer:The date follows the standard format so  syntax is correct. The problem is semantic. I would check it after parsing because the grammar would need too many checks and it would be very hard to work with.

3. What happens with `for 1h30m` if DURATION tries `Nh` before `NhMm`? Explain it with how ordered choice and the full-line match work.

   Answer:It takes only 1h, and 30m is left over. The choice already succeeded, so PEG does not go back to try NhMm. The line must match to the end.Whole command fails and the result is nil.

4. A context-free grammar can be ambiguous: one string, two parse trees. Why can a PEG never return two different results for one input? What does it give up in exchange?

   Answer:PEG takes the first alternative that matches. Does not look at the second one  there is only one result. In exchange, the order is important: a bad order can hide the right alternative, like 1h before 1h30m.

Sources and help used (if any):Cloude help with code and explanation + video in youtube about DNF and PEG
