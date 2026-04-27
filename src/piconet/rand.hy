(import jax)

(setv _keygen_stack [])

(defn keygen [#^ int seed]
  (setv key (jax.random.key seed))
  (while True
    (setv [key result] (jax.random.split key :num 2))
    (yield result)))


(defn with-seed [#^ int seed]
  )
