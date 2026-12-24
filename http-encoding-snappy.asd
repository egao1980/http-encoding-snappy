(defsystem "http-encoding-snappy"
  :version "0.1.2"
  :description "snappy Content-Encoding adapter over compression-protocol"
  :author "Nikolai Matiushev"
  :license "MIT"
  :depends-on ("http-protocol" "compression-protocol" (:version "cl-stack-snappy" "1.3.1.5"))

  :serial t
  :pathname "src"
  :components ((:file "package")
               (:file "backend"))
  :in-order-to ((test-op (test-op "http-encoding-snappy/tests"))))

(defsystem "http-encoding-snappy/tests"
  :depends-on ("http-encoding-snappy" "http-protocol/conformance" (:version "rove" "0.15.1") (:version "rove-fixtures" "0.1.2"))
  :pathname "tests"
  :serial t
  :components ((:file "package")
               (:file "conformance"))
  :perform (test-op (o c)
             (unless (symbol-call :http-encoding-snappy/tests :run-conformance)
               (error "http-protocol/conformance failed for snappy"))))
