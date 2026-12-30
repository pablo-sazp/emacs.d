;; Here go all auctex + latex writing settings

;;AucTEX
(use-package auctex
  :hook
  (LaTeX-mode . (lambda ()
                  ;; Minor modes
                  (turn-on-reftex)
                  (variable-pitch-mode)
                  (visual-line-mode)
                  (display-line-numbers-mode 1)
                  (smartparens-mode -1) ; Does not play nice with math input
		  (prettify-symbols-mode)
                  ;; Local display settings
                  (setq-local sentence-end-double-space nil) ; Jump to points with M-e
                  (setq-local display-line-numbers 'absolute)
                  (setq-local line-spacing 0.1)
                  ;; Other
                  (pdf-tools-install t t t nil)))
  :config
  (add-hook 'TeX-after-compilation-finished-functions #'TeX-revert-document-buffer) ; Revert pdf buffer after compilation
  (setq TeX-auto-save t)
  (setq TeX-parse-self t)
  (setq TeX-electric-math '("$" . "$"))
  (setq TeX-electric-sub-and-superscript t) ;Auto brackets in math mode
  ;; (setq reftex-cite-format		; Reftex custom cite comands
  ;; 	'((?\C-m . "\\parencite{%l}")
  ;;         (?t    . "\\textcite{%l}")))
  (setq TeX-save-query nil)		;Do not ask for saving - always save
  (setq-default TeX-master nil)
  (setq LaTeX-command-style '(("" "%(PDF)%(latex) -synctex=1 -shell-escape %S%(PDFout)")))
  ;; (setq-default TeX-engine 'pdftex)
  :custom
  (prettify-symbols-unprettify-at-point 'right-edge)
  (font-latex-fontify-script 'invisible)
  )

;; Better PDF reader
(use-package pdf-tools
  :config
  (pdf-tools-install t)
  :hook
  (pdf-view-mode . pdf-view-roll-minor-mode)
  :bind
  (:map pdf-view-mode-map
	("C-s" . isearch-forward)))

;; Custom functions
(defun my/text-parreference-TeX (reftype)
  "Inserts a reference of the type (REFTYPE #ref)"
  (interactive "sInsert text: ")
  (insert (format "\\textbf{(%s " reftype))
  (reftex-reference)
  (insert ")}"))

(defun my/text-reference-TeX (reftype)
  "Inserts a reference of the type (REFTYPE #ref)"
  (interactive "sInsert text: ")
  (insert (format "\\textbf{%s " reftype))
  (reftex-reference)
  (insert "}"))

(add-hook 'LaTeX-mode-hook
	  (lambda () 
	    (define-key LaTeX-mode-map (kbd "C-c r") 'my/text-parreference-TeX)
	    (define-key LaTeX-mode-map (kbd "C-c M-r") 'my/text-reference-TeX))
	  )

(provide 'auctex-custom)
