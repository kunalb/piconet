;;; Utility macros to make Py more expressive

; todo syntax sugar to match annotation
(defmacro defcontextvar [vartype varname [default None]]
  "Avoid repeating variable names for context vars, and still have a global value"
  `(setv #^ (get hy.I.contextvars.ContextVar ~vartype) ~varname
         (hy.I.contextvars.ContextVar ~(hy.models.String varname))
         ~@(if (is default None) '() `(~default))))


; (defreader f
;   (&reader.slurp-space)
;   (setv dims [])
;   (assert (= (&reader.getc) "("))
;   (while (not (&reader.peek-and-getc) ")")
;     (&reader.slurp-space)
;     (dims.append (&reader.parse-one-form)))
;   (&reader.slurp-space)
;   (assert (= (&reader.getc) ")"))
;
;   (#^ hy.I.jaxtyping.Float[hy.I.jax.])
;   )
