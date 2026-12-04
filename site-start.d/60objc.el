;; -*- lexical-binding: nil; -*-

;; Seems like emacs support for obj-c is pretty poor,
;; but this should at least help some
(add-to-list 'auto-mode-alist '("\\.mm\\'" . objc-mode))
