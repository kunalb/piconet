(import contextlib [AbstractContextManager])

(import piconet.cm [defer with_defer])


(defclass SomeCM[AbstractContextManager]

  (defn __init__ [self]
    (setv self.exited False))

  (defn __exit__ [self #* args #** kwargs]
    (setv self.exited True)))

(defn [with_defer] some_fn [test_cm]
  (defer test_cm)
  (return 1))

(defn test_with_defer []
  (let [test_cm (SomeCM)]
    (assert (= 1 (some_fn test_cm)))
    (assert test_cm.exited)))
