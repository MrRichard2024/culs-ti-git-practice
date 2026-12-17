# Task 2: answers

Answer in a few sentences each, in your own words.

1. Your representation: how do you write an NFA, and how is a DFA state named after a set of NFA states? Did you have to change task 1 for it?

   Answer: I write an NFA like my DFA, but a letter leads to a list of states not to one state. A DFA state is named after the whole set of NFA states. For example [:p0 :p1]. The set is sorted so the same set always has the same name. I did not have to change task1.

2. An NFA with n states can need a DFA with up to 2ⁿ states. Why exactly 2ⁿ, and why is that an upper bound?
nb
   Answer:DFA state is a set of NFA states. Each NFA state is in the set or not, so there are 2 options. For n states it is 2 * 2 *  2 ... = 2^n. There cannot be more sets, so this is the maximum. In code i hAVE  4  :p0 :p1 and :p0 :p1 so we have 2^4.

3. Why does `third-from-end-a` need all 8 states, so that no smaller DFA exists? Hint: what must the DFA remember about the last three symbols? Find two words that end in different states and a suffix that tells them apart.

   Answer: DFA state is a set of NFA states. Each NFA state is either in the set or not, so there are 2 options for each one. For n states this is 2 * 2 * ... * 2 = 2^n sets. There are no other sets, so a DFA cannot have more states. For example, 4 states give at most 2^4 = 16.


4. Your construction builds only reachable subsets. For `third-from-end-a`, how many of the 16 subsets of {q0, q1, q2, q3} are never reached, and why do all reached ones contain q0?

   Answer:8 of the 16 sets are never reached. q0 has a loop: on a and on b it goes to itself. So q0 is in every set.

5. Bonus only: what is the ε-closure, and where in `nfa-accepts?` and `nfa->dfa` did you have to apply it?

   Answer: don't do because i not clever 

Sources and help used (if any):Cloude and video from youtube about Nfa.
