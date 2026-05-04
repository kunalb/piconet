(import argparse)
(require hyrule.control [defmain])

(import piconet.train :as t)
(import piconet.model :as mod)
(import piconet.tokenizer :as tok)
(import piconet.checkpointer :as ckpt)
(import piconet.dataloader :as dl)


(defn serve [args]
  (print args))


(defn train [args]
  (let [model (mod.make-model)
        dataloader (dl.make-dataloader)
        tokenizer (tok.make-tokenizer)
        checkpointer (ckpt.make-checkpointer)
        trainer (t.make-trainer dataloader tokenizer model checkpointer)]
    (trainer)))


(defn main []
  "Explicitly available as an entrypoint"
  (setv parser (argparse.ArgumentParser))
  (setv subparsers (parser.add-subparsers))

  (setv trainparser (subparsers.add-parser "train"))
  (trainparser.set-defaults :cmd "train")
  (setv serveparser (subparsers.add-parser "serve"))
  (serveparser.set-defaults :cmd "serve")

  (setv args (parser.parse-args))

  (match args.cmd
         "serve" (serve args)
         (| "train"  _) (train args)))


(defmain []
  (main))
