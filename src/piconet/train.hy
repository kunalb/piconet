; Minimal, experimental trainer using jax

(import typing [NamedTuple])

(import jax)
(jax.config.update "jax_platforms" "cpu")

(import jaxtyping :as jt)

(import piconet.cm [with_defer defer])
(import piconet.rand [with-seed jax-rand])


; todo: figure out a better/lispy way to handle configurations
; something that can be recorded more easily and passed around
; and then expose this elegantly
; at the very least nested named tuples

(defclass ModelConfig [NamedTuple]
  (setv
    #^ int dim_model 4
    #^ int dim_key 4
    #^ int dim_value 4
    ))

(defclass Config [NamedTuple]
  (setv
    #^ int seed 1337
    #^ int batches 1000
    ))


(defclass Model [NamedTuple]
    #^ (get jt.Float '(jax.Array)) wo
    #^ (get jt.Float '(jax.Array)) wu
    #^ (get jt.Float '(jax.Array "vocab_size dim_model")) we
    #^ (get jt.Float '(jax.Array "dim_model dim_key")) wq
    #^ (get jt.Float '(jax.Array "dim_model dim_value")) wv
    #^ (get jt.Float '(jax.Array "dim_model dim_key")) wk
    )


(defn [with_defer] train [config checkpointer dataloader tokenizer model]
  "Build the model"
  (print "Training...")
  (setv config (Config))
  (defer (with-seed config.seed))
  (print (jax-rand)))


(defn make-trainer [dataloader tokenizer model checkpointer]
  (fn [] (print "Training...")))
