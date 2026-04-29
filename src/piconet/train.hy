; Minimal, experimental trainer using jax

(import typing [NamedTuple])

(import jax)
(jax.config.update "jax_platforms" "cpu")

(import piconet.cm [with_defer defer])


; todo: figure out a better way to handle configurations
; something that can be recorded more easily and passed around
; and then expose this elegantly
(defclass Config [NamedTuple]
  (setv
    #^ int batches 1000
    #^ int dim_model 4))

(defn [with_defer] train []
  "Build the model"
  (print "Training...")
  (setv config (Config))

  )
