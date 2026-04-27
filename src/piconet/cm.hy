;;; Utility functions with context managers
; todo: Add this to note on python, this is a fun bit
; todo: Add async support

(import contextvars [ContextVar])
(import functools [wraps])
(import contextlib [ExitStack contextmanager])


(setv #^ (get ContextVar ExitStack) _defer_stack
      (ContextVar "_defer_stack"))


(defn defer [#* args #** kwargs]
  (.enter_context (_defer_stack.get) #* args #** kwargs))


(defn with_defer [f]
  "Clean up context managers on function exit."
  ((wraps f)
    (fn [#* args #** kwargs]
      (with [cleanup (ExitStack)
             _ (_defer_stack.set cleanup)]
        (f #* args #** kwargs)))))
