;;; os/omarchy/config.el -*- lexical-binding: t; -*-

;; Follow Omarchy's light/dark mode, the counterpart to the macOS appearance
;; hook in config.org. Omarchy records the mode of the current theme in its
;; generated colors.toml (`mode = "light"'); older themes used a light.mode
;; marker file instead.

(defvar +omarchy-light-theme 'doom-one-light
  "Doom theme to use when the current Omarchy theme is light.")

(defvar +omarchy-dark-theme 'doom-one
  "Doom theme to use when the current Omarchy theme is dark.")

(defvar +omarchy-state-directory (expand-file-name "~/.local/state/omarchy/current/")
  "Where Omarchy keeps the current theme name and its generated assets.")

(defun +omarchy-light-p ()
  "Return non-nil if the current Omarchy theme is a light theme."
  (let ((theme-dir (expand-file-name "theme" +omarchy-state-directory)))
    (or (file-exists-p (expand-file-name "light.mode" theme-dir))
        (let ((colors (expand-file-name "colors.toml" theme-dir)))
          (and (file-readable-p colors)
               (with-temp-buffer
                 (insert-file-contents colors)
                 (re-search-forward "^[ \t]*mode[ \t]*=[ \t]*[\"']?light\\b" nil t)))))))

(defun +omarchy-theme ()
  "Return the Doom theme matching Omarchy's current light/dark mode."
  (if (+omarchy-light-p) +omarchy-light-theme +omarchy-dark-theme))

(defun +omarchy-sync-theme-h (&rest _)
  "Switch to the Doom theme matching Omarchy, if it isn't already active."
  (let ((theme (+omarchy-theme)))
    (unless (equal (ensure-list doom-theme) (list theme))
      (mapc #'disable-theme custom-enabled-themes)
      (setq doom-theme theme)
      (doom-init-theme-h))))

;; `omarchy-theme-set' replaces the theme/ directory wholesale (which would
;; drop a watch on it) and then rewrites theme.name in place, so watch that.
(let ((theme-name (expand-file-name "theme.name" +omarchy-state-directory)))
  (when (file-exists-p theme-name)
    (require 'filenotify)
    (file-notify-add-watch theme-name '(change) #'+omarchy-sync-theme-h)))
