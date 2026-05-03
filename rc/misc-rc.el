(require 'ansi-color)

(keymap-global-set "C-x C-g" 'find-file-at-point)
(keymap-global-set "C-c i m" 'imenu)

(setq-default inhibit-splash-screen t
     	      make-backup-files nil
	          tab-width 4
    	      indent-tabs-mode nil
    	      compilation-scroll-output t)
