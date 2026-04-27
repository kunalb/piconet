;;; Utility functions to have context managers clear on exit

(import functools [wraps])
(import contextlib [ExitStack contextmanager])

(defn defer [f]
  "Clean up context managers on function exit."
  (defn [(wraps f)] wrapper [#* args #** kwargs]
    (with [cleanup (ExitStack)]
      (f #* args #** kwargs :x cleanup)))
  (return wrapper))


; (defn adefer [f]
;   "Async version of defer"
;   (defn [(wraps f)] wrapper [#* args #** kwargs]
;     (with [cleanup (AsyncExitStack)]
;       (await (f #* args #** kwargs :x cleanup)))))
