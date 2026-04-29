;;; Utility macros to make Py more expressive

(defmacro defcontextvar [vartype varname [default None]]
  "Avoid repeating variable names for context vars, and still have a global value"
  `(setv #^ (get hy.I.contextvars.ContextVar ~vartype) ~varname
         (hy.I.contextvars.ContextVar ~(hy.models.String varname))
         ~@(if (is default None) '() `(~default))))
