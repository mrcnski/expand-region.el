;;; markdown-mode-expansions.el --- expansions for markdown mode  -*- lexical-binding: t; -*-

;; Copyright (C) 2026  Free Software Foundation, Inc.

;; Author: Marcin S.
;; Keywords: marking region markdown

;; This program is free software; you can redistribute it and/or modify
;; it under the terms of the GNU General Public License as published by
;; the Free Software Foundation, either version 3 of the License, or
;; (at your option) any later version.

;; This program is distributed in the hope that it will be useful,
;; but WITHOUT ANY WARRANTY; without even the implied warranty of
;; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
;; GNU General Public License for more details.

;; You should have received a copy of the GNU General Public License
;; along with this program.  If not, see <http://www.gnu.org/licenses/>.

;;; Commentary:
;;
;;  - Additions implemented here:
;;    - er/mark-markdown-inline-code
;;    - er/mark-markdown-outside-inline-code
;;
;; Both delegate to `markdown-inline-code-at-point', whose match data
;; markdown-mode documents: group 1 is the opening backquotes, group 2 the
;; code fragment itself, group 3 the closing backquotes.

;;; Code:

(require 'expand-region-core)

(declare-function markdown-inline-code-at-point "markdown-mode")

(defun er/mark-markdown-inline-code ()
  "Mark the contents of the Markdown inline code span around point."
  (interactive)
  (when (markdown-inline-code-at-point)
    (set-mark (match-end 2))
    (goto-char (match-beginning 2))))

(defun er/mark-markdown-outside-inline-code ()
  "Mark the Markdown inline code span around point, backquotes included."
  (interactive)
  (when (markdown-inline-code-at-point)
    (set-mark (match-end 3))
    (goto-char (match-beginning 1))))

(defun er/add-markdown-mode-expansions ()
  "Add Markdown-specific expansions for buffers in `markdown-mode'."
  (set (make-local-variable 'er/try-expand-list)
       (append er/try-expand-list
               '(er/mark-markdown-inline-code
                 er/mark-markdown-outside-inline-code))))

(er/enable-mode-expansions 'markdown-mode #'er/add-markdown-mode-expansions)

(provide 'markdown-mode-expansions)

;;; markdown-mode-expansions.el ends here
