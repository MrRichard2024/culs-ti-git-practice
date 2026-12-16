# Task 1: deterministic finite automata.
# Self-check from assignments/automata-peg: janet dfa/test.janet
#
# Choose your own representation of a DFA. The tests only call the three
# functions below and read the four example automata by name.

(defn accepts?
  ```
  True when `dfa` accepts the string `input`, false otherwise. A byte
  outside the alphabet, or a missing transition, rejects: never an error.
  ```
  [dfa input]
 (var state (get dfa :start))
  (each byte input
   (set state (get-in dfa [:delta state byte])))
  (= true (get-in dfa [:accept state])))

(defn complete?
  "True when `dfa` has a transition for every state and every symbol of its alphabet."
  [dfa]
    (var ok true)
  (each state (get dfa :states)
    (each byte (get dfa :alphabet)
      (if (= nil (get-in dfa [:delta state byte]))
        (set ok false))))
  ok)

(defn state-count
  "The number of states of `dfa`."
  [dfa]
  (length (get dfa :states)))

# Even number of `a`s, over {a, b}. Minimal and complete.
(def even-as
  {:states [:even :odd]
   :alphabet [97 98]  # a, b
   :start :even
   :accept {:even true}
   :delta {:even {97 :odd 98 :even}
           :odd {97 :even 98 :odd}}})

# Binary numbers divisible by 3, over {0, 1}. Minimal and complete.
(def div-by-3
  {:states [:r0 :r1 :r2]
   :alphabet [48 49]  # 0, 1
   :start :r0
   :accept {:r0 true}
   :delta {	:r0 {48 :r0 49 :r1}
           		:r1 {48 :r2 49 :r0}
                      		:r2 {48 :r1 49 :r2}}})
# Words that end with `ab`, over {a, b}. Minimal and complete.
(def ends-with-ab
  {:states [:none :a :ab]
   :alphabet [97 98]  # a, b
   :start :none
   :accept {:ab true}
   :delta {	:none {97 :a 98 :none}
           		:a {97 :a 98 :ab}
           			:ab {97 :a 98 :none}}})

# Exactly the word `ab`, over {a, b}, with no dead state, so incomplete.
(def exactly-ab
  {:states [:s0 :s1 :s2]
   :alphabet [97 98]  # a, b
   :start :s0
   :accept {:s2 true}
   :delta {:s0 {97 :s1}
           :s1 {98 :s2}
           :s2 {}}})