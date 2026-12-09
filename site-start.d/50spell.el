;; -*- lexical-binding: nil; -*-

(use-package flyspell
  :ensure nil ;; built-in, don't download

  :custom
  (ispell-program-name "hunspell")
  (ispell-dictionary "en_US")
  ;; could set path to personal dictionary, defaults to ~/.hunspell_<dict>
  (ispell-personal-dictionary nil)
  ;; Occasional use for norwegian dictionaries
  ;; (they have nynorsk, but not bokmål)
  ;; Honestly, the bokmål dictionary isn't that great
  ;; Run ispell-change-dictionary to select the norwegian one
  ;; Just use the gnome character map to insert chars, since the
  ;; norwegian dvorak layout can't insert 'ø' without a special
  ;; international keyboard.
  ;; TODO: use ispell-initialize-spellchecker-hook instead?
  (ispell-local-dictionary-alist '(
								   ("en_US"
									"[[:alpha:]]"
									"[^[:alpha:]]"
									"['’]"
									nil
									("-d" "en_US")
									nil
									utf-8)
								   ("nb_NO"
									"[[:alpha:]]"
									"[^[:alpha:]]"
									"[']"
									nil
									("-d" "nb_NO")
									;; This was required on debian
									;;("-d" "no")
									nil
									utf-8))
								 )
  )
