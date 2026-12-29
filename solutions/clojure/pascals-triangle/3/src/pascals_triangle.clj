(ns pascals-triangle)


(defn calc-next-row
  "right and left of the previous row"
  [last-row]
  (->> last-row
       rest
       (map + last-row)
       (#(concat [1N] % [1N]))))


(def triangle (iterate calc-next-row [1]))

(defn row [n] (nth triangle (dec n)))
