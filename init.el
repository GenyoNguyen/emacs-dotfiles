(setq custom-file "~/.config/emacs/custom.el")
(package-initialize)

(load "~/.config/emacs/rc/rc.el")
(load "~/.config/emacs/rc/misc-rc.el")

(add-to-list 'default-frame-alist '(font . "mononoki-16"))

(set-frame-parameter nil 'alpha-background 90)
(add-to-list 'default-frame-alist `(alpha-background . 90))

(tool-bar-mode 0)
(menu-bar-mode 0)
(scroll-bar-mode 0)
(tooltip-mode 0)
(column-number-mode 1)
(winner-mode 1)
(electric-pair-mode 1)
(show-paren-mode 1)
(global-display-line-numbers-mode 1)
(savehist-mode 1)
(recentf-mode 1)
(setq display-line-numbers-type 'relative)

(load-file custom-file)

(rc/require-theme 'gruber-darker)

(when (string= system-type "darwin")
  (setq dired-use-ls-dired nil))

;; c-mode
(setq-default c-basic-offset 4)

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

;;; multiple cursors
(rc/require 'multiple-cursors)

(keymap-global-set "C-C C-C"  'mc/edit-lines)
(keymap-global-set "C->"          'mc/mark-next-like-this)
(keymap-global-set "C-<"          'mc/mark-previous-like-this)
(keymap-global-set "C-c C-<"      'mc/mark-all-like-this)
(keymap-global-set "C-\""         'mc/skip-to-next-like-this)
(keymap-global-set "C-:"          'mc/skip-to-previous-like-this)

;;; dired
(require 'dired-x)
(setq dired-omit-files
      (concat dired-omit-files "\\|^\\..+$"))
(setq-default dired-dwim-target t)
(setq dired-listing-switches "-alh")
(setq dired-mouse-drag-files t)

;;; modern completion stack
(rc/require
 'vertico
 'orderless
 'marginalia
 'embark-consult)

(vertico-mode 1)
(marginalia-mode 1)

(setq completion-styles '(orderless basic))

(keymap-global-set "M-X" #'consult-mode-command)

(keymap-global-set "C-c f" #'consult-fd)
(keymap-global-set "C-c p s" #'consult-ripgrep)
(keymap-global-set "C-c p f" #'project-find-file)
(keymap-global-set "C-c o a" #'consult-org-agenda)
(keymap-global-set "C-c p r" #'consult-recent-file)

(keymap-global-set "C-c b b" #'consult-buffer)
(keymap-global-set "C-c b k" #'kill-current-buffer)

;; Corfu + cape

(rc/require 'corfu 'cape)
(global-corfu-mode)

(setq corfu-cycle t)
(setq corfu-auto t)
(setq corfu-history-mode t)

(add-to-list 'completion-at-point-functions #'cape-file)
(add-to-list 'completion-at-point-functions #'cape-dabbrev)
