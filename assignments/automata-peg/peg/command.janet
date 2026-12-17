# Task 3: a command language parsed with a PEG.
# Self-check from assignments/automata-peg: janet peg/test.janet
#
# Write the grammar from the spec as rules of one PEG. Convert numbers,
# escapes and durations with captures inside the grammar, so that :main
# captures exactly one value: the finished dictionary.

(def grammar
  (peg/compile
    ~{:S (some " ")
      :_ (any " ")
      :end (+ (> 0 " ") -1)
      :tag (* "#" (<- (some (+ (range "az" "09") "-"))) :end)
      :tags (* (constant :tags) (group (any (* :S :tag))))
      :hour (number (+ (* (range "01") :d) (* "2" (range "03"))))
      :minute (number (* (range "05") :d))
      :at (* :S "at" :end :S (constant :time)
             (/ (* (constant :hour) :hour ":" (constant :minute) :minute) ,struct)
             :end)
      :word (* (+ (* "today" (constant :today))
                  (* "week" (constant :week))
                  (* "all" (constant :all)))
               :end)
      :stop (* "stop" :end (constant :command) (constant :stop) (? :at))
      :done (* "done" :end (constant :command) (constant :done)
               :S (constant :id) (number (* (range "19") (any :d))) :end)
      :list (* "list" :end (constant :command) (constant :list)
               (? (* :S (constant :range) :word)) :tags)
      :main (/ (* :_ (+ :stop :done :list) :_ -1) ,struct)}))

(defn parse
  "The command `line` as a dictionary, or nil when it is not a command."
  [line]
  (first (peg/match grammar line)))