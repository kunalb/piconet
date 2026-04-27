(import contextlib [AbstractContextManager])

(import piconet.cm [defer])


(defclass SomeCM[AbstractContextManager]

  (defn __init__ [self]
    (setv self.exited False))

  (defn __exit__ [self #* args #** kwargs]
    (setv self.exited True)))

(defn [defer] some_fn [test_cm x]
  (x.enter_context test_cm)
  (return 1))

(defn test_defer []
  (let [test_cm (SomeCM)]
    (assert (= 1 (some_fn test_cm)))
    (assert test_cm.exited)))
