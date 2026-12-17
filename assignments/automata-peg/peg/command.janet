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

      # title: quoted or bare words
      :quoted (* "\"" (% (some (+ (* "\\" (<- (set "\"\\")))
                                  (<- (if-not (set "\"\\") 1)))))
                 "\"" :end)
      :keyword (* (+ "due" "at" "for") :end)
      :bare-word (* (not (+ "#" :keyword)) (some (if-not (set " \"") 1)))
      :bare (<- (* :bare-word (any (* :S :bare-word))))
      :title (* :S (constant :title) (+ :quoted :bare))

      # tags
      :tag (* "#" (<- (some (+ (range "az" "09") "-"))) :end)
      :tags (* (constant :tags) (group (any (* :S :tag))))

      # date, time, duration
      :year (number (4 :d))
      :month (number (+ (* "0" (range "19")) (* "1" (range "02"))))
      :day (number (+ (* "0" (range "19")) (* (range "12") :d) (* "3" (range "01"))))
      :due (* :S "due" :end :S (constant :date)
              (/ (* (constant :year) :year "-" (constant :month) :month
                    "-" (constant :day) :day) ,struct)
              :end)
      :hour (number (+ (* (range "01") :d) (* "2" (range "03"))))
      :minute (number (* (range "05") :d))
      :at (* :S "at" :end :S (constant :time)
             (/ (* (constant :hour) :hour ":" (constant :minute) :minute) ,struct)
             :end)
      :int (number (some :d))
      :length (+ (/ (* :int "h" :int "m") ,(fn [h m] (+ (* 60 h) m)))
                 (/ (* :int "h") ,(fn [h] (* 60 h)))
                 (* :int "m"))
      :for (* :S "for" :end :S (constant :duration) :length :end)

      # commands
      :word (* (+ (* "today" (constant :today))
                  (* "week" (constant :week))
                  (* "all" (constant :all)))
               :end)
      :stop (* "stop" :end (constant :command) (constant :stop) (? :at))
      :done (* "done" :end (constant :command) (constant :done)
               :S (constant :id) (number (* (range "19") (any :d))) :end)
      :list (* "list" :end (constant :command) (constant :list)
               (? (* :S (constant :range) :word)) :tags)
      :start (* "start" :end (constant :command) (constant :start)
                :title :tags (? :at))
      :add (* "add" :end (constant :command) (constant :add)
              :title :tags (? (* :due (? :at))) (? :for))
      :main (/ (* :_ (+ :stop :done :list :start :add) :_ -1) ,struct)}))

(defn parse
  "The command `line` as a dictionary, or nil when it is not a command."
  [line]
  (first (peg/match grammar line)))
