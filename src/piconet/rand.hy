(import contextvars [ContextVar])
(import jax)

(setv #^ (get ContextVar ExitStack) _keygen
      (ContextVar "_keygen"))

(defn keygen [#^ int seed]
  (setv key (jax.random.key seed))
  (while True
    (setv [key result] (jax.random.split key :num 2))
    (yield result)))


(defn with-seed [#^ int seed]
  ()
  )
