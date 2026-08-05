;;; foundry.el --- Foundry support for Emacs -*- lexical-binding:t -*-

;; Author: gabehellz <gabehellz@proton.me>
;; Maintainer: gabehellz <gabehellz@proton.me>
;; Created: 14 Oct 2025
;; Version: 0.1
;; Keywords: foundry, solidity, evm
;; URL: https://github.com/gabehellz/foundry.el

;;; Commentary:

;; This package provides integration of the Foundry toolkit for Emacs.
;; Enjoy!

;;; Code:

;;;###autoload
(defun foundry-version (&optional message)
  "Show the version of the foundry.el package.
Interactively, or when MESSAGE is non-nill, show in the echo area."
  (interactive)
  (let ((version (with-temp-buffer
		   (insert-file-contents-literally (locate-library "foundry.el"))
		   (goto-char (point-min))
		   (save-match-data
		     (if (re-search-forward "\\(?:;; Version: \\([^z-a]*?$\\)\\)" nil nil)
			 (substring-no-properties (match-string 1))
		       "N/A")))))
    (if (or message (called-interactively-p 'interactive))
	(message "%s" version)
      version)))

(provide 'foundry)
;;; foundry.el ends here
