(let [input (map parse-long (re-seq #"\d+" (slurp "input.txt")))]
(reduce * (map key (take 3 (sort-by val (frequencies input)))))
)
