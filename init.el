(require 'package)
(require 'dap-mode)
(require 'lsp-mode)
(require 'lsp-pyright)
(require 'lsp-treemacs)
(require 'lsp-ui)
(require 'tree-sitter)
(require 'tree-sitter-langs)
(add-to-list 'package-archives
	     '("melpa" . "https://melpa.org/packages/") t)
(package-initialize)
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages
   '(catppuccin-theme dap-mode eat lsp-mode lsp-pyright lsp-treemacs
		      lsp-ui tree-sitter tree-sitter-langs)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
(load-theme 'catppuccin :no-confirm)

(setq display-line-numbers-type 'relative) 
(global-display-line-numbers-mode)

(setq magit-define-global-key-bindings "recommended")

(lsp-treemacs-sync-mode 1)

(setq lsp-keymap-prefix "s-l")1
(add-hook 'prog-mode-hook #'lsp-deferred)

(global-set-key (kbd "M-o") 'ace-window)

(global-set-key (kbd "C-c t") 'treemacs-select-window)

(setq lsp-pyright-langserver-command "basedpyright")
(add-hook 'python-mode-hook #'lsp-deferred)  ;; or lsp-deferred for faster startup
(global-tree-sitter-mode)

(add-hook 'after-init-hook #'global-company-mode)

;; Optional: specify clangd arguments
(setq lsp-clients-clangd-args '("--header-insertion=never"))

;; Enable lsp-mode for C and C++
(add-hook 'c-mode-hook #'lsp-deferred)
(add-hook 'c++-mode-hook #'lsp-deferred)

;; You can choose a server connection using M-x lsp-execute-code-action
;; and then selecting "Switch Connections", or directly with M-x lsp-sql-switch-connection.

;; To change the database, use M-x lsp-execute-code-action and select
;; "Switch Database" (or M-x lsp-sql-switch-database).
 (add-hook 'sql-mode-hook 'lsp)
 (setq lsp-sqls-workspace-config-path nil)
