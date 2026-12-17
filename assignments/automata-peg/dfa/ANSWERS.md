# Task 1: answers

Answer in a few sentences each, in your own words.

1. Your representation: how do you write Q, Σ, δ, q₀ and F? Why did you choose it?

   Answer:Q = :states ; Σ = :alphabet; q0 = :start; F :accept; δ= :delta
I chose it because the whole automaton is in one place, so one function works for all four automata
2. Why is the empty word accepted by `even-as` and `div-by-3`? Which state does your automaton end in on it?

   Answer:Answer: empty word has no letters. the automaton stays in its start state. For even-as this is :even because there are zero as and zera is even. For div-by-3 it is :r0 .Empty word counts as 0 and 0 is / by 3. Both states are accepting so the word


3. `exactly-ab` is incomplete. Add the missing dead state on paper. Which transitions lead to it? Compare two choices for a byte outside Σ: rejecting it, as `accepts?` must, or raising an error. Why is rejecting consistent with the definition of a language over Σ?

   Answer:The missing transitions go to the dead state: b from :s0  from :s1 and both letters from :s2. The dead state goes to itself on both letters. A language over Σ contains only words made of letters from Σ, so a word with another byte is not in the language. Rejecting says exactly that. An error would give no answer at all.

4. Why can `div-by-3` not have fewer than 3 states? Give, for each pair of its states, a word that is accepted from one state and rejected from the other.

   Answer:r0 and r1: empty word r0 accepts, r1 rejects.  r0 and r2: accepts r1 and r2: word 1, reject
So no two states can be merged because one state cannot both accept and reject the same wordд
Sources and help used (if any): Claude : explanations, code templates and parts of the code, checking.
