;;; $DOOMDIR/config.el -*- lexical-binding: t; -*-

;; Place your private configuration here! Remember, you do not need to run 'doom
;; sync' after modifying this file!


;; Some functionality uses this to identify you, e.g. GPG configuration, email
;; clients, file templates and snippets. It is optional.
;; (setq user-full-name "John Doe"
;;       user-mail-address "john@doe.com")

;; Doom exposes five (optional) variables for controlling fonts in Doom:
;;
;; - `doom-font' -- the primary font to use
;; - `doom-variable-pitch-font' -- a non-monospace font (where applicable)
;; - `doom-big-font' -- used for `doom-big-font-mode'; use this for
;;   presentations or streaming.
;; - `doom-symbol-font' -- for symbols
;; - `doom-serif-font' -- for the `fixed-pitch-serif' face
;;
;; See 'C-h v doom-font' for documentation and more examples of what they
;; accept. For example:
;;
;;(setq doom-font (font-spec :family "Fira Code" :size 12 :weight 'semi-light)
;;      doom-variable-pitch-font (font-spec :family "Fira Sans" :size 13))
;;
;; If you or Emacs can't find your font, use 'M-x describe-font' to look them
;; up, `M-x eval-region' to execute elisp code, and 'M-x doom/reload-font' to
;; refresh your font settings. If Emacs still can't find your font, it likely
;; wasn't installed correctly. Font issues are rarely Doom issues!

;; There are two ways to load a theme. Both assume the theme is installed and
;; available. You can either set `doom-theme' or manually load a theme with the
;; `load-theme' function. This is the default:
(setq doom-theme 'doom-one)

;; This determines the style of line numbers in effect. If set to `nil', line
;; numbers are disabled. For relative line numbers, set this to `relative'.
(setq display-line-numbers-type 'relative)

;; If you use `org' and don't want your org files in the default location below,
;; change `org-directory'. It must be set before org loads!
(setq org-directory "~/org/")


;; Whenever you reconfigure a package, make sure to wrap your config in an
;; `after!' block, otherwise Doom's defaults may override your settings. E.g.
;;
;;   (after! PACKAGE
;;     (setq x y))
;;
;; The exceptions to this rule:
;;
;;   - Setting file/directory variables (like `org-directory')
;;   - Setting variables which explicitly tell you to set them before their
;;     package is loaded (see 'C-h v VARIABLE' to look up their documentation).
;;   - Setting doom variables (which start with 'doom-' or '+').
;;
;; Here are some additional functions/macros that will help you configure Doom.
;;
;; - `load!' for loading external *.el files relative to this one
;; - `use-package!' for configuring packages
;; - `after!' for running code after a package has loaded
;; - `add-load-path!' for adding directories to the `load-path', relative to
;;   this file. Emacs searches the `load-path' when you load packages with
;;   `require' or `use-package'.
;; - `map!' for binding new keys
;;
;; To get information about any of these functions/macros, move the cursor over
;; the highlighted symbol at press 'K' (non-evil users must press 'C-c c k').
;; This will open documentation for it, including demos of how they are used.
;; Alternatively, use `C-h o' to look up a symbol (functions, variables, faces,
;; etc).
;;
;; You can also try 'gd' (or 'C-c c d') to jump to their definition and see how
;; they are implemented.
;; Add custom lisp directory to load-path
(add-to-list 'load-path (expand-file-name "lisp" doom-user-dir))

;; Require the background-image-mode package
;; (require 'background-image-mode)

;; ;; Enable background image mode in specific modes or buffers
;; (add-hook 'text-mode-hook 'background-image-mode)
;; (add-hook 'org-mode-hook 'background-image-mode)
;; LSP Mode for TypeScript
;; (setq treesit-extra-load-path '("/.emacs.d/.local/straight/build-29.4/tree-sitter-langs/bin"))

  ;; /home/mmaazahmed/.emacs.d/.local/straight/build-29.4/tree-sitter-langs/bin:
(setq auth-sources '("~/.authinfo"))
(add-hook 'window-setup-hook #'doom-big-font-mode)
(setq doom-theme 'doom-monokai-pro)
;; Function to switch to doom-pine theme in visual mode
;; (defun my/evil-visual-mode-hook ()
;;   (load-theme 'doom-pine t))

;; ;; Function to switch to doom-gruvbox-light theme in normal mode
;; (defun my/evil-normal-mode-hook ()
;;   (load-theme 'doom-gruvbox-light t))

;; ;; Add hooks to change theme on entering/exiting visual mode
;; (add-hook 'evil-visual-state-entry-hook 'my/evil-visual-mode-hook)
;; (add-hook 'evil-normal-state-entry-hook 'my/evil-normal-mode-hook)
;; ( &optional ARG)
(after! evil
  ;; Define \ as a prefix key in Normal mode
  (define-prefix-command 'my-backslash-prefix)
  (define-key evil-normal-state-map (kbd "\\") 'my-backslash-prefix)

  ;; Example key bindings under the \ prefix
  (define-key my-backslash-prefix (kbd "a") 'execute-extended-command) ;; \ a for M-x
  (define-key my-backslash-prefix (kbd "b") 'switch-to-buffer)         ;; \ b for buffer switch
  (define-key my-backslash-prefix (kbd "r") 'evil-redo)         ;; \ b for buffer switch
  (define-key my-backslash-prefix (kbd "f") 'beginning-of-defun)         ;; \ b for buffer switch
  (define-key my-backslash-prefix (kbd "F") 'end-of-defun)         ;; \ b for buffer switch

  (define-key my-backslash-prefix (kbd "t") '+toggle-vterm)         ;; \ b for buffer switch
  (define-key my-backslash-prefix (kbd "o") 'better-jumper-jump-backward)         ;; \ b for buffer switch
  ;; Add other bindings as needed
)
;; Function to set cursor color and shape
(defun set-cursor-appearance (color shape blink)
       "Set the cursor COLOR, SHAPE, and BLINK state."
       (when blink
         (send-string-to-terminal "\033[?12h"))   ;; Enable blinking
       (unless blink
         (send-string-to-terminal "\033[?12l"))   ;; Disable blinking
                ( send-string-to-terminal (format "\033]12;%s\a" color)) ;; Set cursor color
       (send-string-to-terminal (if (string= shape "bar") "\033[5 q" "\033[2 q"))) ;; Set cursor shape
(defun enter-normal-state ()
  ;; (print "entering normal state")
  (set-cursor-appearance "green" "block" t))

(defun enter-insert-state ()
  ;; (print "entering intert state")
  (set-cursor-appearance "red" "bar" t))

(defun enter-emacs-state ()
  ;; (print "entering emacs state")
  (set-cursor-appearance "orange" "block" nil))

(defun enter-motion-state ()
  ;; (print "entering motion state")
  (set-cursor-appearance "blue" "block" nil))

(defun enter-visual-state ()
  ;; (print "entering visual state")
  (set-cursor-appearance "gray80" "block" nil))

(defun enter-operator-state ()
  ;; (print "entering operator state")

  (set-cursor-appearance "purple" "block" nil))
;; Add exit hooks to return to normal state
(defun exit-insert-state ()
  ;; (print "exiting insert state")
  (set-cursor-appearance "green" "block" nil))

(defun exit-visual-state ()
  ;; (print "exiting visual state")
  (set-cursor-appearance "green" "block" nil))

(defun exit-operator-state ()
  ;; (print "exiting operator state")
  (set-cursor-appearance "green" "block" nil))
;;getting transparent on terminal start up
(defun on-after-init ()
  (unless (display-graphic-p (selected-frame))
    (add-hook 'evil-normal-state-entry-hook 'enter-normal-state)
    (add-hook 'evil-insert-state-entry-hook 'enter-insert-state)
    (add-hook 'evil-emacs-state-entry-hook 'enter-emacs-state)
    (add-hook 'evil-motion-state-entry-hook 'enter-motion-state)
    (add-hook 'evil-visual-state-entry-hook 'enter-visual-state)
    (add-hook 'evil-operator-state-entry-hook 'enter-operator-state)


    (add-hook 'evil-insert-state-exit-hook 'exit-insert-state)
    (add-hook 'evil-visual-state-exit-hook 'exit-visual-state)
    (add-hook 'evil-operator-state-exit-hook 'exit-operator-state)
    (set-face-background 'default "unspecified-bg" (selected-frame))
    ))
(add-hook 'window-setup-hook 'on-after-init)

;; fx cursor in terminal
(use-package! evil-terminal-cursor-changer
  :hook (tty-setup . evil-terminal-cursor-changer-activate))
;; (set-face-background 'default nil)


;; --- for transparent in guii--
(set-frame-parameter nil 'alpha-background 36)
(add-to-list 'default-frame-alist '(alpha-background . 36))

;; (add-to-list 'treesit-language-source-alist
;;              '(html "https://github.com/tree-sitter/tree-sitter-html.git"))
;; (add-to-list 'treesit-language-source-alist
;;              '(bash "https://github.com/tree-sitter/tree-sitter-bash.git"))
;; (add-to-list 'treesit-language-source-alist
;;              '(typescript "https://github.com/tree-sitter/tree-sitter-typescript.git"))
;; (add-to-list 'treesit-language-source-alist
;;              '(css "https://github.com/tree-sitter/tree-sitter-css.git"))
(use-package! key-chord
  :defer t
  :config
  (key-chord-mode 1)
  ;; Set up the key chord with a 0.2-second delay
  (setq key-chord-two-keys-delay 0.2)
  ;; Map 'jk' to escape
  (key-chord-define-global "jk" 'evil-normal-state))
(use-package lsp-mode
  :ensure t
  :commands (lsp lsp-deferred)
  :hook ((typescript-mode . lsp-deferred)
         (tsx-mode . lsp-deferred))
  :custom
  (setq lsp-headerline-breadcrumb-enable t)
  (setq lsp-headerline-breadcrumb-enable-symbol-numbers t)
  (setq lsp-headerline-breadcrumb-mode t)
  :bind
  (("C-c l d" . lsp-describe-session)
   ("C-c l r" . lsp-rename)
   ("C-c l f" . lsp-format-buffer)
   ("C-c l a" . lsp-execute-code-action)))

(use-package typescript-mode
  :ensure t
  :mode (("\\.ts\\'" . typescript-mode)
         ("\\.js\\'" . typescript-mode))
  :hook ((typescript-mode . flycheck-mode)
         (typescript-mode . eldoc-mode)
         (typescript-mode . tree-sitter-hl-mode)
         (typescript-mode . writeroom-mode)
         (typescript-mode . smartparens-mode))
  :custom
  (typescript-indent-level 2)
  :delight "ts")

(use-package tsx-ts-mode
  :ensure nil  ; It's a built-in mode if tree-sitter is enabled in Emacs
  :mode ("\\.tsx\\'")  ; Use only for .tsx files
  :hook ((tsx-ts-mode . lsp-deferred)
         (tsx-ts-mode . flycheck-mode)
         (tsx-ts-mode . smartparens-mode))
  :custom
  (lsp-headerline-breadcrumb-enable t)
  :delight "tsx-ts")

(use-package vterm
  :load-path "~/emacs-libvterm/build"
  :commands vterm)
(use-package flycheck
  :ensure t
  :hook (typescript-mode . flycheck-mode)
  :custom
  (flycheck-disabled-checkers '(typescript-tslint)))

(use-package smartparens
  :ensure t
  :config
  (require 'smartparens-config)
  (add-hook 'typescript-mode-hook #'smartparens-mode))



(after! tree-sitter
  (add-to-list 'tree-sitter-major-mode-language-alist '(typescript-ts-mode . typescript))
  (add-to-list 'tree-sitter-major-mode-language-alist '(tsx-ts-mode . tsx)))
;; ;; Enable Tree-sitter for TypeScript
;; (use-package tree-sitter
;;   :ensure t
;;   :hook (typescript-mode . tree-sitter-mode))

;; (use-package tree-sitter-langs
;;   :ensure t
;;   :after tree-sitter)

;; (tree-sitter-require 'typescript)

;; (use-package treesit
;;       :mode (("\\.tsx\\'" . tsx-ts-mode)
;;              ("\\.js\\'"  . typescript-mode)
;;              ("\\.mjs\\'" . typescript-mode)
;;              ("\\.mts\\'" . typescript-mode)
;;              ("\\.cjs\\'" . typescript-mode)
;;              ("\\.ts\\'"  . typescript-mode)
;;              ("\\.jsx\\'" . tsx-ts-mode)
;;              ("\\.json\\'" .  json-ts-mode)
;;              ("\\.Dockerfile\\'" . dockerfile-ts-mode)
;;              ("\\.prisma\\'" . prisma-ts-mode)
;;              ;; More modes defined here...
;;              )
;;       :preface
;;       (defun os/setup-install-grammars ()
;;         "Install Tree-sitter grammars if they are absent."
;;         (interactive)
;;         (dolist (grammar
;;                  '((css . ("https://github.com/tree-sitter/tree-sitter-css" "v0.20.0"))
;;                    (bash "https://github.com/tree-sitter/tree-sitter-bash")
;;                    (html . ("https://github.com/tree-sitter/tree-sitter-html" "v0.20.1"))
;;                    (javascript . ("https://github.com/tree-sitter/tree-sitter-javascript" "v0.21.2" "src"))
;;                    (json . ("https://github.com/tree-sitter/tree-sitter-json" "v0.20.2"))
;;                    (python . ("https://github.com/tree-sitter/tree-sitter-python" "v0.20.4"))
;;                    (go "https://github.com/tree-sitter/tree-sitter-go" "v0.20.0")
;;                    (markdown "https://github.com/ikatyang/tree-sitter-markdown")
;;                    (make "https://github.com/alemuller/tree-sitter-make")
;;                    (elisp "https://github.com/Wilfred/tree-sitter-elisp")
;;                    (cmake "https://github.com/uyha/tree-sitter-cmake")
;;                    (c "https://github.com/tree-sitter/tree-sitter-c")
;;                    (cpp "https://github.com/tree-sitter/tree-sitter-cpp")
;;                    (toml "https://github.com/tree-sitter/tree-sitter-toml")
;;                    (tsx . ("https://github.com/tree-sitter/tree-sitter-typescript" "v0.20.3" "tsx/src"))
;;                    (typescript . ("https://github.com/tree-sitter/tree-sitter-typescript" "v0.20.3" "typescript/src"))
;;                    (yaml . ("https://github.com/ikatyang/tree-sitter-yaml" "v0.5.0"))
;;                    (prisma "https://github.com/victorhqc/tree-sitter-prisma")))
;;           (add-to-list 'treesit-language-source-alist grammar)
;;           ;; Only install `grammar' if we don't already have it
;;           ;; installed. However, if you want to *update* a grammar then
;;           ;; this obviously prevents that from happening.
;;           (unless (treesit-language-available-p (car grammar))
;;             (treesit-install-language-grammar (car grammar)))))

;;       ;; Optional, but recommended. Tree-sitter enabled major modes are
;;       ;; distinct from their ordinary counterparts.
;;       ;;
;;       ;; You can remap major modes with `major-mode-remap-alist'. Note
;;       ;; that this does *not* extend to hooks! Make sure you migrate them
;;       ;; also
;;       (dolist (mapping
;;                '((python-mode . python-ts-mode)
;;                  (css-mode . css-ts-mode)
;;                  (typescript-mode . typescript-mode)
;;                  (js-mode . typescript-mode)
;;                  (js2-mode . typescript-mode)
;;                  (c-mode . c-ts-mode)
;;                  (c++-mode . c++-ts-mode)
;;                  (c-or-c++-mode . c-or-c++-ts-mode)
;;                  (bash-mode . bash-ts-mode)
;;                  (css-mode . css-ts-mode)
;;                  (json-mode . json-ts-mode)
;;                  (js-json-mode . json-ts-mode)
;;                  (sh-mode . bash-ts-mode)
;;                  (sh-base-mode . bash-ts-mode)))
;;         (add-to-list 'major-mode-remap-alist mapping))
;;       :config
;;       (os/setup-install-grammars))





(use-package lsp-ui
  :ensure t
  :commands lsp-ui-mode
  :hook (lsp-mode . lsp-ui-mode)
  :custom
  (lsp-ui-doc-enable t)
  (lsp-ui-doc-position 'bottom)
  (lsp-ui-sideline-enable t))

;; Enable auto-save-visited-mode for TypeScript files
(add-hook 'typescript-mode-hook #'auto-save-visited-mode)
(add-hook 'tsx-ts-mode-hook #'auto-save-visited-mode)
(setq auto-save-visited-interval 0.5)  ;; Set interval to 0 for immediate saving
(add-hook 'css-mode-hook 'emmet-mode)
(add-hook 'html-mode-hook 'emmet-mode)

;; (defun my/grep-in-project (&optional term) "Run grep in current project. If TERM is not nil it will be used as initial value." (interactive) (let* ((pattern (read-string "Pattern: " (or term ""))) ;; add an extra space to be able to start typing more filters (pattern (concat pattern " "))) (call-interactively #'(lambda () (interactive) (consult-ripgrep (project-root (project-current)) pattern)))))

(defun my-search-for-css-class ()
  "Search for CSS class in related HTML and CSS files."
  (interactive)
  (let ((class-name (thing-at-point 'symbol t)))  ; Ensure class name is extracted as a string
    (if class-name
        (let* ((project-root (projectile-project-root))
               (search-term (regexp-quote (format ".%s" class-name))))  ; Prepare the search term
          (consult-ripgrep project-root  ; Set the project root for the search
                           ;; :grep-args '("rg" "--type" "css" "--type" "html")  ; Specify file types
                           (concat search-term " -- -g *.css")))  ; Place search term last as per usage
      (message "No class name found at point."))))  ; Handle case where no class is found

(map! :leader
      :desc "Search for CSS class" "c s" #'my-search-for-css-class)

;; (defun my-search-for-css-class ()
;;   "Search for CSS class in related HTML and CSS files."
;;   (interactive)
;;   (let ((class-name (thing-at-point 'symbol t)))  ; Ensure class name is extracted as a string
;;     (if class-name
;;         (let* ((project-root (projectile-project-root))
;;                (search-term (regexp-quote (format "#.%s" class-name))))  ; Prepare the search term
;;           ;; Debug output
;;           (message "Searching for: %s in %s" search-term project-root)
;;           (let ((command (format "rg --no-heading --no-line-number --only-matching '%s' '%s' --glob '*.css' --glob '*.html'"
;;                                  search-term project-root)))  ; Construct the command
;;             (message "Running command: %s" command)  ; Show the command being run
;;             (consult--async-command command  ; Execute the command
;;                                      :name (format "Search for class %s" class-name)  ; Name the source for clarity
;;                                      )))  ; Optionally, set a narrow key
;;       (message "No class name found at point."))))  ; Handle case where no class is found

;; (map! :leader
;;       :desc "Search for CSS class" "c s" #'my-search-for-css-class)







(defun my-goto-css-class-definition ()
  "Jump to the definition of the CSS class at point in HTML and CSS files."
  (interactive)
  (let ((class-name (thing-at-point 'symbol t)))  ; Get the class name under the cursor
    (if (and class-name (not (string-empty-p class-name)))  ; Check for valid class name
        (let* ((search-command (format "rg --no-heading --line-number --glob '*.html' --glob '*.css' '\\.%s'" class-name))
               (output (shell-command-to-string search-command)))  ; Run the search command
          (if (string-empty-p output)  ; Check if there are no matches
              (message "No matches found for class: %s" class-name)
            ;; Process the first result
            (let* ((first-result (car (split-string output "\n" t)))  ; Get the first line of output
                   (file-and-line (split-string first-result ":"))  ; Split the line into file and line number
                   (file (car file-and-line))
                   (line (string-to-number (cadr file-and-line))))  ; Convert line number to integer
              ;; Attempt to open the file and jump to the line
              (condition-case err
                  (progn
                    (find-file file)  ; Open the file
                    (goto-char (point-min))  ; Go to the beginning of the file
                    (forward-line (1- line))  ; Move to the specific line (1-based index)
                    (message "Jumped to %s at line %d" file line))  ; Display confirmation
                (error
                 (message "Error opening file: %s" (error-message-string err)))))))
      (message "No class name found at point."))))  ; Handle case where no class name is found

;; Keybinding to trigger the function
(map! :leader
      :desc "Go to CSS class definition" "c S" #'my-goto-css-class-definition)

;; ;; for window-select
;; (custom-set-faces!
;;   '(aw-leading-char-face
;;     :foreground "white" :background "purple"
;;     :weight bold :height 2.5 :box (:line-width 10 :color "red")))
(map! :leader
      :desc "ace-window select" "s w" #'ace-window)
;; (setq fancy-splash-image "~/background-images/eclipse.jpg")
(require 'battery)
(if (and battery-status-function
         (not (equal (alist-get ?L (funcall battery-status-function))
                     "N/A")))
    (prin1-to-string `(display-battery-mode 1))
  "")


(defadvice! prompt-for-buffer (&rest _)
  :after '(evil-window-split evil-window-vsplit)
  (projectile-find-file))


;; (after! consult
;;   (set-face-attribute 'consult-file nil :inherit 'consult-buffer)
;;   (setf (plist-get (alist-get 'perl consult-async-split-styles-alist) :initial) ";"))



(after! centaur-tabs
  (centaur-tabs-mode -1)
  (setq centaur-tabs-height 36
        centaur-tabs-set-icons t
        centaur-tabs-modified-marker "o"
        centaur-tabs-close-button "×"
        centaur-tabs-set-bar 'above
        centaur-tabs-gray-out-icons 'buffer)
  (centaur-tabs-change-fonts "P22 Underground Book" 160))

;; (setq evil-normal-state-tag   (propertize "Normal" 'face '((:background "green" :foreground "black")))
;;       evil-emacs-state-tag    (propertize "Emacs" 'face '((:background "orange" :foreground "black")))
;;       evil-insert-state-tag   (propertize "Insert" 'face '((:background "red") :foreground "white"))
;;       evil-motion-state-tag   (propertize "Motion" 'face '((:background "black") :foreground "white"))
;;       evil-visual-state-tag   (propertize "Visual" 'face '((:background "grey80" :foreground "black")))
;;       evil-operator-state-tag (propertize "Operator" 'face '((:background "purple"))))
(setq doom-modeline-modal-icon nil)
(defface doom-modeline-evil-normal
  '((t (:background "green" :foreground "black" :weight bold)))
  "Face for Evil normal state in the mode line."
  :group 'doom-modeline)

(defface doom-modeline-evil-emacs
  '((t (:background "orange" :foreground "black" :weight bold)))
  "Face for Evil emacs state in the mode line."
  :group 'doom-modeline)

(defface doom-modeline-evil-insert
  '((t (:background "red" :foreground "white" :weight bold)))
  "Face for Evil insert state in the mode line."
  :group 'doom-modeline)

(defface doom-modeline-evil-visual
  '((t (:background "grey80" :foreground "black" :weight bold)))
  "Face for Evil visual state in the mode line."
  :group 'doom-modeline)

(defface doom-modeline-evil-motion
  '((t (:background "black" :foreground "white" :weight bold)))
  "Face for Evil motion state in the mode line."
  :group 'doom-modeline)

(defface doom-modeline-evil-operator
  '((t (:background "purple" :foreground "white" :weight bold)))
  "Face for Evil operator state in the mode line."
  :group 'doom-modeline)

(setq evil-normal-state-tag   (propertize " NORMAL ➤ " 'face 'doom-modeline-evil-normal)
      evil-emacs-state-tag    (propertize " EMACS ➤ " 'face 'doom-modeline-evil-emacs)
      evil-insert-state-tag   (propertize " INSERT ➤ " 'face 'doom-modeline-evil-insert)
      evil-motion-state-tag   (propertize " MOTION ➤ " 'face 'doom-modeline-evil-motion)
      evil-visual-state-tag   (propertize " VISUAL ➤ " 'face 'doom-modeline-evil-visual)
      evil-operator-state-tag (propertize " OPERATOR ➤ " 'face 'doom-modeline-evil-operator))

(defun setup-doom-modeline-evil-states () ;; setting up colors
  (set-face-attribute 'doom-modeline-evil-normal-state nil   :background "green"  :foreground "black")
  (set-face-attribute 'doom-modeline-evil-emacs-state nil    :background "orange" :foreground "black")
  (set-face-attribute 'doom-modeline-evil-insert-state nil   :background "red"    :foreground "white")
  (set-face-attribute 'doom-modeline-evil-motion-state nil   :background "blue"   :foreground "white")
  (set-face-attribute 'doom-modeline-evil-visual-state nil   :background "gray80" :foreground "black")
  (set-face-attribute 'doom-modeline-evil-operator-state nil :background "purple"))

(add-hook 'doom-modeline-mode-hook 'setup-doom-modeline-evil-states)


;; (defun my-load-svg-separator (file)
;;   "Load an SVG file as an image."
;;   (create-image file 'png nil))
;; (use-package doom-modeline
;;   :init
;;   (doom-modeline-init)
;;   :config
;;   ;; Set up the SVG separator
;;   (setq doom-modeline-icon t) ; Show icons
;;   (setq doom-modeline-major-mode-icon t) ; Show major mode icon

;;   ;; Add the SVG separator
;;   (setq doom-modeline-bar-width 3)
;;   (setq-default mode-line-format
;;                 (list
;;                  ;; Other elements can be added here
;;                  (my-load-svg-separator "/misc/separator.svg")
;;                  " "
;;                  "%b" ;; buffer name
;;                  " "
;;                  ;; More elements can be added here
;;                  )))
(defun +toggle-vterm ()
  "Toggle the vterm instance."
  (interactive)
  (if (get-buffer "*vterm*")
      (if (and (eq (selected-window) (get-buffer-window "*vterm*"))
               (get-buffer-window "*vterm*"))
          (delete-window (get-buffer-window "*vterm*"))
        (switch-to-buffer "*vterm*"))
    (vterm)))
(map! :n "t" (cmd! (execute-kbd-macro (kbd "SPC o t"))))
(map! :leader
      "0" #'+toggle-vterm) ;; This binds SPC 0 to toggle vterm)
;;  (setq vterm-shell (executable-find "zsh"))
(setq lsp-pylsp-server-command "~/.local/bin/pylsp")

(after! lsp-pylsp
  (setq lsp-pylsp-plugins-pylint-args '("--disable=C0114" "C0115" "C0116" "D103"))
  (setq lsp-pylsp-plugins-autopep8-enabled t) ;; for autopep8
  ) ;; Disable docstring-related warnings
;; (after! flycheck
;;   (setq flycheck-checker-error-threshold 1000)) ;;
;; (after! flycheck
;;   (setq-default flycheck-disabled-checkers '(typescript-tslint)))



;;ultra-scroll
(use-package ultra-scroll
  ;:load-path "~/code/emacs/ultra-scroll" ; if you git clone'd instead of using vc
  ;:vc (:url "https://github.com/jdtsmith/ultra-scroll") ; For Emacs>=30
  :init
  (setq scroll-conservatively 3 ; or whatever value you prefer, since v0.4
        scroll-margin 0)        ; important: scroll-margin>0 not yet supported
  :config
  (ultra-scroll-mode 1))


;;custom macros

;; (defalias 'local-spoof-link
;;    (kmacro "p 0 f s x f / l l v e e e e e e e c l o c a l h s <backspace> o s t : 8 0 8 3 <escape> / h t t p s <return> e x e l v e e e e e e e c l o c a l h p <backspace> o s t : 3 0 0 0 <escape> 0 y y"))

(defalias 'spoofy
   (kmacro "p ^ f s x f c c / \\ / RET l o c a l h o s t : 8 0 8 3 M-[ 2 7 u / h t t p s RET f s x e w c / ? RET l o c a l h o s t : 3 0 0 0 M-[ 2 7 u ^ d d"))

;;maps for macros
(map! :leader
      :desc "local spoofed link"
      "m s" #'spoofy)

(use-package forge
  :after magit)
;; (package! solaire-mode :disable t)


;; (use-package! aidermacs
;;   :bind (("C-c a" . aidermacs-transient-menu))
;;   :config
;;   ;; Set API keys securely – ideally from a function or env var
;;   (setenv "OPENROUTER_API_KEY" (my-get-openrouter-api-key))

;;   :custom
;;   (aidermacs-default-model "openrouter/deepseek-coder:reasoner") ;; <-- KEY PART
;;   (aidermacs-default-chat-mode 'architect))


;; (setenv "OPENROUTER_API_KEY"
;;         (let ((auth (car (auth-source-search :host "openrouter" :require '(:secret)))))
;;           (funcall (plist-get auth :secret))))
;; (use-package! aidermacs
;;   :bind (("C-c a" . aidermacs-transient-menu))
;;   :config
;;   ;; Load API key securely from auth-source
;;   (require 'auth-source)
;;   (setenv "AIDER_API_KEY"
;;           (let ((auth (car (auth-source-search :host "deepseek" :require '(:secret)))))
;;             (when auth
;;               (funcall (plist-get auth :secret)))))

;;   :custom
;;   (aidermacs-default-model "deepseek/deepseek-reasoner")
;;   (aidermacs-default-chat-mode 'architect))

(use-package! aidermacs
  :bind (("C-c a" . aidermacs-transient-menu))
  :config
  ;; Load API key securely from auth-source
  (require 'auth-source)
  (setenv "AIDER_API_KEY"
          (let ((auth (car (auth-source-search :host "deepseek" :require '(:secret)))))
            (when auth
              (funcall (plist-get auth :secret)))))

  :custom
  ;; Default model (can be changed dynamically)
  (aidermacs-default-model "deepseek/deepseek-reasoner")
  (aidermacs-default-chat-mode 'architect))

;; List of available models
(defvar my-aidermacs-models
  '("deepseek/deepseek-reasoner"
    "deepseek/deepseek-chat")
  "List of AiderMacs models to choose from.")

;; Function to pick a model dynamically
(defun aidermacs-choose-model ()
  "Prompt to select a model for AiderMacs."
  (interactive)
  (let ((model (completing-read "Choose model: " my-aidermacs-models nil t)))
    (setq aidermacs-default-model model)
    (message "AiderMacs model set to: %s" model)))

;; Optional: bind the model switcher to a key
(global-set-key (kbd "C-c m") #'aidermacs-choose-model)


(after! writeroom-mode
  ;; Don't hide the modeline in Zen Mode
  (setq writeroom-mode-line t))


;; (use-package! mermaid-mode
;;   :mode ("\\.mmd\\'" "\\.mermaid\\'"))

;; (add-hook 'mermaid-mode-hook
;;           (lambda ()
;;             (add-hook 'after-save-hook #'mermaid-compile nil t)))


(use-package! mermaid-mode
  :mode ("\\.mmd\\'" "\\.mermaid\\'")
  :hook (mermaid-mode . (lambda ()
                          (add-hook 'after-save-hook #'mermaid-compile nil t))))
(defvar my/mermaid-output-scale 2
  "Scale factor for Mermaid CLI output images.")

(defun my/mermaid-compile-file-silent (file)
  "Run mmdc without showing a compilation buffer, with higher resolution."
  (let ((output (concat (file-name-sans-extension file) ".png")))
    (start-process "mermaid-cli" nil
                   "mmdc"
                   "-i" file
                   "-o" output
                   "-s" (number-to-string my/mermaid-output-scale))))


(advice-add 'mermaid-compile-file :override #'my/mermaid-compile-file-silent)


(map! :leader
      "H" (lookup-key doom-leader-map (kbd "h")))

;; maps for frame navigation
(map! :leader
      :desc "switch to left frame" "h" #'evil-window-left)

(map! :leader
      :desc "switch to right frame" "l" #'evil-window-right)

(map! :leader
      :desc "switch to top frame" "k" #'evil-window-up)

(map! :leader
      :desc "switch to bottom frame" "j" #'evil-window-down)

(map! :n "s-p" #'+treemacs/toggle)

(after! treemacs
  (evil-define-key 'treemacs treemacs-mode-map (kbd "s-p") #'+treemacs/toggle)
)

(setenv "PATH" (concat "/opt/homebrew/bin:" (getenv "PATH")))
(setq exec-path (append '("/opt/homebrew/bin") exec-path))
(setq format-sql-region "pg_format")

(use-package magit
  :bind ("C-x g" . magit-status)
  :custom
  (magit-git-executable "/opt/homebrew/bin/git"))

;; ~/.doom.d/config.el
(after! lsp-mode
  ;; Avoid accidentally adding nested/random workspace folders
  (setq lsp-auto-guess-root nil
        lsp-keep-workspace-alive nil)

  ;; Optional: less noisy multi-root behavior
  (setq lsp-restart 'auto-restart))

(require 'acp)
(require 'agent-shell)


(setq agent-shell-anthropic-claude-environment
      (agent-shell-make-environment-variables
       "ANTHROPIC_API_KEY" (auth-source-pass-get 'secret "anthropic-api-key")
       "HTTPS_PROXY" "http://proxy.example.com:8080"))
