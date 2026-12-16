# Task 2: from NFA to DFA.
# Self-check from assignments/automata-peg: janet nfa/test.janet
# Bonus self-check: janet nfa/test-epsilon.janet
#
# Choose your own representation of an NFA. `nfa->dfa` returns a DFA in
# your own task 1 representation, so it runs on the functions imported here.

(import ../dfa/dfa)

(defn nfa-accepts?
  ```
  True when `nfa` accepts the string `input`, false otherwise. Track the
  set of states the NFA can be in. A byte outside the alphabet rejects.
  ```
  [nfa input]
   (var current {(get nfa :start) true})          # сначала одна фишка, на старте
  (each byte input
    (def reached @{})                            # куда попадут фишки
    (each state (keys current)
      (each target (get-in nfa [:delta state byte] [])
        (put reached target true)))
    (set current reached))
  (var ok false)                                 # пока финиш не найден
  (each state (keys current)
    (if (get-in nfa [:accept state])
      (set ok true)))                           # фишка стоит на финише
  ok)

(defn nfa->dfa
  ```
  The DFA that the subset construction builds from `nfa`: one state for
  each subset of NFA states reachable from the start, and no others.
  ```
  [nfa]
  
  (def start [(get nfa :start)])
  (def delta @{})
  (def accept @{})
  (def work @[start])  # subsets still to process
  (while (not (empty? work))
   (def subset (array/pop work))
   (unless (get delta subset)
    
 (def row @{})
     (each byte (get nfa :alphabet)
    (def reached @{})
        (each state subset
          (each target (get-in nfa [:delta state byte] [])
            (put reached target true)))
       (def target-subset (tuple ;(sort (keys reached))))
       (put row byte target-subset)
        (array/push work target-subset))
     (put delta subset row)
     (each state subset
      (if (get-in nfa [:accept state])
       (put accept subset true)))))
  {:states (keys delta)
   	:alphabet (get nfa :alphabet)
  		 :start start
  			 :accept accept
   				:delta delta})

# Words whose third symbol from the end is `a`, over {a, b}. The 4-state
# NFA from the spec: q0 loops on a and b, guesses the `a`, counts two more.


# Words that end with `ab`, over {a, b}. The 3-state NFA from the spec.
(def ends-with-ab-nfa
  {:states [:p0 :p1 :p2]
   :alphabet [97 98]  # a, b
   :start :p0
   :accept {:p2 true}
   :delta {:p0 {97 [:p0 :p1] 98 [:p0]}
           	:p1 {98 [:p2]}
           		:p2 {}}})

# Words that end with `ab`, over {a, b}. The 3-state NFA from the spec.

# Words whose third symbol from the end is `a`, over {a, b}. The 4-state
# NFA from the spec: q0 loops on a and b, guesses the `a`, counts two more.

(def third-from-end-a
  {:states [:q0 :q1 :q2 :q3]
   :alphabet [97 98]  # a, b
   :start :q0
   :accept {:q3 true}
   :delta {:q0 {97 [:q0 :q1] 98 [:q0]}
           	:q1 {97 [:q2] 98 [:q2]}
           		:q2 {97 [:q3] 98 [:q3]}
           			:q3 {}}})

# Bonus: ε-NFAs for a*b* and for a+ | b+, over {a, b}.
(def a-star-b-star nil) # TODO (bonus)
(def a-plus-or-b-plus nil) # TODO (bonus)
