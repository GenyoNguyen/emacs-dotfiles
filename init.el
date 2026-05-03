(setq custom-file "~/.config/emacs/custom.el")
(package-initialize)

(load "~/.config/emacs/rc/rc.el")
(load "~/.config/emacs/rc/misc-rc.el")

(add-to-list 'default-frame-alist '(font . "mononoki-16"))

(set-frame-parameter nil 'alpha-background 40)
(add-to-list 'default-frame-alist `(alpha-background . 40))

(tool-bar-mode 0)
(menu-bar-mode 0)
(scroll-bar-mode 0)
(column-number-mode 1)
(winner-mode 1)
(electric-pair-mode 1)
(show-paren-mode 1)
(global-display-line-numbers-mode 1)
(setq display-line-numbers-type 'relative)

(load-file custom-file)

(rc/require-theme 'gruber-darker)

;; ido
(rc/require 'smex 'ido-completing-read+)

(ido-mode 1)
(ido-everywhere 1)
(ido-ubiquitous-mode 1)

(keymap-global-set "M-x" 'smex)
(keymap-global-set "M-X" 'smex-major-mode-commands)
;; Old M-x
(keymap-global-set "C-c C-c M-x" 'execute-extended-command)

(when (string= system-type "darwin")
  (setq dired-use-ls-dired nil))

;; paredit
(rc/require 'paredit)

(defun rc/turn-on-paredit ()
  (interactive)
  (paredit-mode 1))

(add-hook 'emacs-lisp-mode-hook  'rc/turn-on-paredit)
(add-hook 'clojure-mode-hook     'rc/turn-on-paredit)
(add-hook 'lisp-mode-hook        'rc/turn-on-paredit)
(add-hook 'common-lisp-mode-hook 'rc/turn-on-paredit)
(add-hook 'scheme-mode-hook      'rc/turn-on-paredit)
(add-hook 'racket-mode-hook      'rc/turn-on-paredit)

;; Emacs lisp
(add-hook 'emacs-lisp-mode-hook
          'lambda ()
          (keymap-local-set "C-c C-j"
                            (quote eval-print-last-sexp)))

;; Whitespace mode
(defun rc/set-up-whitespace-handling ()
  (interactive)
  (whitespace-mode 1)
  (add-to-list 'write-file-functions 'delete-trailing-whitespace))

(add-hook 'c++-mode-hook 'rc/set-up-whitespace-handling)
(add-hook 'c-mode-hook 'rc/set-up-whitespace-handling)
(add-hook 'simpc-mode-hook 'rc/set-up-whitespace-handling)
(add-hook 'emacs-lisp-mode 'rc/set-up-whitespace-handling)
(add-hook 'lua-mode-hook 'rc/set-up-whitespace-handling)
(add-hook 'rust-mode-hook 'rc/set-up-whitespace-handling)
(add-hook 'markdown-mode-hook 'rc/set-up-whitespace-handling)
(add-hook 'python-mode-hook 'rc/set-up-whitespace-handling)

;; magit
(rc/require 'magit)

(setq magit-auto-revert-mode nil)

(keymap-global-set "C-c m s" 'magit-status)
(keymap-global-set "C-c m l" 'magit-log)
