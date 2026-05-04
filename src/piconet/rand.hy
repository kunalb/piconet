(import contextvars [ContextVar])
(import contextlib [contextmanager])
(import jax)

(require piconet.macros [defcontextvar])

(defcontextvar ExitStack _keygen)

(defn keygen [#^ int seed]
  (setv key (jax.random.key seed))
  (while True
    (setv [key result] (jax.random.split key :num 2))
    (yield result)))


(defn [contextmanager] with-seed [#^ int seed]
  (with [_ (_keygen.set (keygen seed))]
    (yield)))


(defn jax-rand []
  (next (_keygen.get)))
