(import argparse)
(require hyrule.control [defmain])

(import piconet.train :as pt)


(defn serve [args]
  (print args))

(defn train [args]
  (pt.train))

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
