(cl:defpackage #:redshank
  (:nicknames #:clee)
  (:use #:cl)
  (:export #:free-vars-for-emacs
           #:values-for-emacs
           
           #:find-free-variables
           #:find-variables
           
           #:tree-walk))

(cl:in-package #:redshank)

#+sbcl
(eval-when (:compile-toplevel :load-toplevel :execute)
  (require :sb-cltl2))


(defun tree-walk (tree fn &key key)
  (subst-if nil (constantly nil) tree
            :key (lambda (sub-tree)
                   (funcall fn (funcall (or key #'identity) sub-tree)))))

(defun find-variables (form &optional env)
  (let ((vars '()))
    (flet ((record-variable (x)
             (when (and (symbolp x)
                        (not (constantp x env)))
               (pushnew x vars))))
      (tree-walk form #'record-variable))
    vars))

(defun macroexpand-all (form &optional env)
  (declare (ignorable env))
  #+sbcl (sb-cltl2:macroexpand-all form env)
  #-sbcl (swank::macroexpand-all form))

(defun special-variable-p (symbol &optional env)
  (declare (ignorable symbol env))
  (eql (or #+sbcl (sb-cltl2:variable-information symbol env))
       :special))

(defmacro %extract-variable (variable specials)
  (declare (special *free-variables*))
  (when (or specials
            (not (special-variable-p variable)))
    (pushnew variable *free-variables*))
  (gensym))

(defun find-free-variables (form &key env (specials t))
  (let ((bindings (loop for v in (find-variables form env)
                        collect (list v `(%extract-variable ,v ,specials))))
        (*free-variables* '()))
    (declare (special *free-variables*))
    ;; macro-expanding picks up free variables as side effect
    (macroexpand-all `(symbol-macrolet ,bindings ,form) env)
    *free-variables*))

(defun values-for-emacs (list &optional package)
  (with-standard-io-syntax
   (let ((*print-case* :downcase)
         (*print-readably* nil)
         (*print-pretty* nil)
         (*package* (or package *package*)))
     (mapcar #'prin1-to-string list))))

(defun free-vars-for-emacs (form-string package &key env specials)
  (let* ((form (swank::from-string form-string))
         (free-vars (reverse (find-free-variables form :env env
                                                  :specials specials))))
    (values-for-emacs free-vars (find-package (string-upcase package)))))
