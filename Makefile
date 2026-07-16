.PHONY: help install install-all install-zsh install-zinit install-apps install-rectangle install-linearmouse install-alttab install-iterm2 install-tmux install-brew backup link-zshrc link-p10k setup-p10k-configs clean uninstall

# Recipes use bash-only syntax ([[ ]]); the system /bin/sh (e.g. dash) doesn't support it.
SHELL := /bin/bash

# Default target
.DEFAULT_GOAL := help

# Variables
HOME_DIR := $(HOME)
ZINIT_DIR := $(HOME_DIR)/.local/share/zinit
ZINIT_BIN := $(ZINIT_DIR)/zinit.git/zinit.zsh
P10K_DIR := $(HOME_DIR)/.p10k
BACKUP_DIR := $(HOME_DIR)/.zsh_backup_$(shell date +%Y%m%d_%H%M%S)
CURRENT_DIR := $(shell pwd)

help: ## Show this help message
	@echo "Usage: make [target]"
	@echo ""
	@echo "Available targets:"
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-20s\033[0m %s\n", $$1, $$2}'

install: backup install-zsh install-zinit link-zshrc link-p10k setup-p10k-configs ## Full installation: backup, install zsh/zinit, and link configs
	@echo "✓ Installation complete!"
	@echo "Please restart your terminal or run: source ~/.zshrc"
	@echo "Run 'make set-default-shell' if zsh isn't your login shell yet."

install-all: install install-apps ## Complete installation including apps
	@echo "✓ Full installation complete (shell + apps)!"

install-brew: ## Install Homebrew (macOS only)
	@if [[ "$$(uname)" == "Darwin" ]]; then \
		if ! command -v brew >/dev/null 2>&1; then \
			echo "Installing Homebrew..."; \
			/bin/bash -c "$$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"; \
			echo "✓ Homebrew installed"; \
		else \
			echo "✓ Homebrew is already installed"; \
		fi; \
	else \
		echo "⚠ Homebrew is only available on macOS"; \
	fi

install-zsh: install-brew ## Install zsh (if not already installed)
	@if ! command -v zsh >/dev/null 2>&1; then \
		echo "Installing zsh..."; \
		if [[ "$$(uname)" == "Darwin" ]]; then \
			brew install zsh; \
		elif [[ "$$(uname)" == "Linux" ]]; then \
			if command -v apt-get >/dev/null 2>&1; then \
				sudo apt-get update && sudo apt-get install -y zsh; \
			elif command -v yum >/dev/null 2>&1; then \
				sudo yum install -y zsh; \
			fi; \
		fi; \
		echo "✓ zsh installed"; \
	else \
		echo "✓ zsh is already installed"; \
	fi

install-zinit: ## Install zinit plugin manager
	@if [[ ! -f $(ZINIT_BIN) ]]; then \
		echo "Installing zinit..."; \
		mkdir -p $(ZINIT_DIR); \
		chmod g-rwX $(ZINIT_DIR); \
		git clone https://github.com/zdharma-continuum/zinit.git $(ZINIT_DIR)/zinit.git; \
		echo "✓ zinit installed successfully"; \
	else \
		echo "✓ zinit is already installed"; \
	fi

install-rectangle: install-brew ## Install Rectangle window manager
	@if [[ "$$(uname)" == "Darwin" ]]; then \
		if [[ -d /Applications/Rectangle.app ]] || brew list --cask rectangle >/dev/null 2>&1; then \
			echo "✓ Rectangle is already installed"; \
		else \
			echo "Installing Rectangle..."; \
			brew install --cask rectangle; \
			echo "✓ Rectangle installed"; \
		fi; \
	else \
		echo "⚠ Rectangle is only available on macOS"; \
	fi

install-linearmouse: install-brew ## Install LinearMouse
	@if [[ "$$(uname)" == "Darwin" ]]; then \
		if [[ -d /Applications/LinearMouse.app ]] || brew list --cask linearmouse >/dev/null 2>&1; then \
			echo "✓ LinearMouse is already installed"; \
		else \
			echo "Installing LinearMouse..."; \
			brew install --cask linearmouse; \
			echo "✓ LinearMouse installed"; \
		fi; \
	else \
		echo "⚠ LinearMouse is only available on macOS"; \
	fi

install-alttab: install-brew ## Install AltTab
	@if [[ "$$(uname)" == "Darwin" ]]; then \
		if [[ -d /Applications/AltTab.app ]] || brew list --cask alt-tab >/dev/null 2>&1; then \
			echo "✓ AltTab is already installed"; \
		else \
			echo "Installing AltTab..."; \
			brew install --cask alt-tab; \
			echo "✓ AltTab installed"; \
		fi; \
	else \
		echo "⚠ AltTab is only available on macOS"; \
	fi

install-iterm2: install-brew ## Install iTerm2
	@if [[ "$$(uname)" == "Darwin" ]]; then \
		if [[ -d /Applications/iTerm.app ]] || brew list --cask iterm2 >/dev/null 2>&1; then \
			echo "✓ iTerm2 is already installed"; \
		else \
			echo "Installing iTerm2..."; \
			brew install --cask iterm2; \
			echo "✓ iTerm2 installed"; \
		fi; \
	else \
		echo "⚠ iTerm2 is only available on macOS"; \
	fi

install-tmux: install-brew ## Install tmux
	@if command -v tmux >/dev/null 2>&1; then \
		echo "✓ tmux is already installed"; \
	else \
		echo "Installing tmux..."; \
		if [[ "$$(uname)" == "Darwin" ]]; then \
			brew install tmux; \
		elif [[ "$$(uname)" == "Linux" ]]; then \
			if command -v apt-get >/dev/null 2>&1; then \
				sudo apt-get update && sudo apt-get install -y tmux; \
			elif command -v yum >/dev/null 2>&1; then \
				sudo yum install -y tmux; \
			fi; \
		fi; \
		echo "✓ tmux installed"; \
	fi

install-apps: install-rectangle install-linearmouse install-alttab install-iterm2 install-tmux ## Install all applications
	@echo "✓ All applications installed"

backup: ## Backup existing zsh configs
	@echo "Creating backup..."
	@mkdir -p $(BACKUP_DIR)
	@if [[ -f $(HOME_DIR)/.zshrc ]]; then \
		cp $(HOME_DIR)/.zshrc $(BACKUP_DIR)/.zshrc; \
		echo "✓ Backed up .zshrc to $(BACKUP_DIR)"; \
	fi
	@if [[ -f $(HOME_DIR)/.p10k.zsh ]]; then \
		cp $(HOME_DIR)/.p10k.zsh $(BACKUP_DIR)/.p10k.zsh; \
		echo "✓ Backed up .p10k.zsh to $(BACKUP_DIR)"; \
	fi
	@if [[ -d $(HOME_DIR)/.p10k ]]; then \
		cp -r $(HOME_DIR)/.p10k $(BACKUP_DIR)/.p10k; \
		echo "✓ Backed up .p10k directory to $(BACKUP_DIR)"; \
	fi

link-zshrc: ## Create symlink for .zshrc
	@echo "Linking .zshrc..."
	@if [[ -f $(HOME_DIR)/.zshrc && ! -L $(HOME_DIR)/.zshrc ]]; then \
		rm -f $(HOME_DIR)/.zshrc; \
	fi
	@ln -sf $(CURRENT_DIR)/.zshrc $(HOME_DIR)/.zshrc
	@echo "✓ Linked .zshrc from $(CURRENT_DIR)/.zshrc to $(HOME_DIR)/.zshrc"

link-p10k: ## Create symlink for .p10k.zsh
	@echo "Linking .p10k.zsh..."
	@if [[ -f $(HOME_DIR)/.p10k.zsh && ! -L $(HOME_DIR)/.p10k.zsh ]]; then \
		rm -f $(HOME_DIR)/.p10k.zsh; \
	fi
	@ln -sf $(CURRENT_DIR)/.p10k.zsh $(HOME_DIR)/.p10k.zsh
	@echo "✓ Linked .p10k.zsh from $(CURRENT_DIR)/.p10k.zsh to $(HOME_DIR)/.p10k.zsh"

setup-p10k-configs: ## Setup p10k config directory with default configs
	@echo "Setting up p10k configs..."
	@mkdir -p $(P10K_DIR)
	@if [[ ! -f $(P10K_DIR)/.p10k-default.zsh ]]; then \
		ln -sf $(CURRENT_DIR)/.p10k.zsh $(P10K_DIR)/.p10k-default.zsh; \
		echo "✓ Created .p10k-default.zsh"; \
	fi
	@if [[ ! -f $(P10K_DIR)/.p10k-vscode.zsh ]]; then \
		ln -sf $(CURRENT_DIR)/.p10k.zsh $(P10K_DIR)/.p10k-vscode.zsh; \
		echo "✓ Created .p10k-vscode.zsh"; \
	fi
	@if [[ ! -f $(P10K_DIR)/.p10k-iterm2.zsh ]]; then \
		ln -sf $(CURRENT_DIR)/.p10k.zsh $(P10K_DIR)/.p10k-iterm2.zsh; \
		echo "✓ Created .p10k-iterm2.zsh"; \
	fi

update-zinit: ## Update zinit and plugins
	@if [[ -d $(ZINIT_DIR)/zinit.git ]]; then \
		echo "Updating zinit..."; \
		cd $(ZINIT_DIR)/zinit.git && git pull; \
		echo "✓ zinit updated"; \
		echo "Run 'zinit self-update' and 'zinit update' in your terminal to update plugins"; \
	else \
		echo "✗ zinit is not installed. Run 'make install-zinit' first."; \
	fi

clean: ## Remove symlinks (keeps backups)
	@echo "Removing symlinks..."
	@if [[ -L $(HOME_DIR)/.zshrc ]]; then \
		rm $(HOME_DIR)/.zshrc; \
		echo "✓ Removed .zshrc symlink"; \
	fi
	@if [[ -L $(HOME_DIR)/.p10k.zsh ]]; then \
		rm $(HOME_DIR)/.p10k.zsh; \
		echo "✓ Removed .p10k.zsh symlink"; \
	fi

uninstall: clean ## Uninstall zinit and remove all configs
	@echo "⚠️  This will remove zinit. Backups will be preserved."
	@read -p "Are you sure? [y/N] " -n 1 -r; \
	echo; \
	if [[ $$REPLY =~ ^[Yy]$$ ]]; then \
		if [[ -d $(ZINIT_DIR) ]]; then \
			rm -rf $(ZINIT_DIR); \
			echo "✓ Removed zinit"; \
		fi; \
		if [[ -d $(P10K_DIR) ]]; then \
			rm -rf $(P10K_DIR); \
			echo "✓ Removed .p10k directory"; \
		fi; \
		echo "✓ Uninstall complete"; \
	else \
		echo "Cancelled."; \
	fi

set-default-shell: install-zsh ## Set zsh as default shell
	@echo "Setting zsh as default shell..."
	@if [[ "$$SHELL" != *"zsh"* ]]; then \
		chsh -s $$(which zsh); \
		echo "✓ Default shell changed to zsh"; \
		echo "Please log out and log back in for changes to take effect"; \
	else \
		echo "✓ zsh is already the default shell"; \
	fi

status: ## Show installation status
	@echo "=== Zsh Setup Status ==="
	@echo ""
	@if command -v brew >/dev/null 2>&1; then \
		echo "Homebrew: ✓ Yes ($$(brew --version | head -1))"; \
	else \
		echo "Homebrew: ✗ No"; \
	fi
	@if command -v zsh >/dev/null 2>&1; then \
		echo "Zsh installed: ✓ Yes ($$(zsh --version))"; \
	else \
		echo "Zsh installed: ✗ No"; \
	fi
	@echo "Default shell: $$SHELL"
	@echo ""
	@echo "Zinit installed: $$(if [[ -f $(ZINIT_BIN) ]]; then echo '✓ Yes'; else echo '✗ No'; fi)"
	@echo "Zinit location: $(ZINIT_DIR)"
	@echo ""
	@if [[ -L $(HOME_DIR)/.zshrc ]]; then \
		echo ".zshrc linked: ✓ Yes -> $$(readlink $(HOME_DIR)/.zshrc)"; \
	elif [[ -f $(HOME_DIR)/.zshrc ]]; then \
		echo ".zshrc linked: ⚠ File exists but not symlinked"; \
	else \
		echo ".zshrc linked: ✗ No"; \
	fi
	@if [[ -L $(HOME_DIR)/.p10k.zsh ]]; then \
		echo ".p10k.zsh linked: ✓ Yes -> $$(readlink $(HOME_DIR)/.p10k.zsh)"; \
	elif [[ -f $(HOME_DIR)/.p10k.zsh ]]; then \
		echo ".p10k.zsh linked: ⚠ File exists but not symlinked"; \
	else \
		echo ".p10k.zsh linked: ✗ No"; \
	fi
	@echo ""
	@echo "p10k configs: $$(if [[ -d $(P10K_DIR) ]]; then echo '✓ Directory exists'; else echo '✗ Not setup'; fi)"
	@if [[ -d $(P10K_DIR) ]]; then \
		echo "  - default: $$(if [[ -f $(P10K_DIR)/.p10k-default.zsh ]]; then echo '✓'; else echo '✗'; fi)"; \
		echo "  - vscode:  $$(if [[ -f $(P10K_DIR)/.p10k-vscode.zsh ]]; then echo '✓'; else echo '✗'; fi)"; \
		echo "  - iterm2:  $$(if [[ -f $(P10K_DIR)/.p10k-iterm2.zsh ]]; then echo '✓'; else echo '✗'; fi)"; \
	fi
	@echo ""
	@echo "=== Applications ==="
	@if [[ "$$(uname)" == "Darwin" ]]; then \
		echo "Rectangle:    $$(if [[ -d /Applications/Rectangle.app ]] || brew list --cask rectangle >/dev/null 2>&1; then echo '✓ Installed'; else echo '✗ Not installed'; fi)"; \
		echo "LinearMouse:  $$(if [[ -d /Applications/LinearMouse.app ]] || brew list --cask linearmouse >/dev/null 2>&1; then echo '✓ Installed'; else echo '✗ Not installed'; fi)"; \
		echo "AltTab:       $$(if [[ -d /Applications/AltTab.app ]] || brew list --cask alt-tab >/dev/null 2>&1; then echo '✓ Installed'; else echo '✗ Not installed'; fi)"; \
		echo "iTerm2:       $$(if [[ -d /Applications/iTerm.app ]] || brew list --cask iterm2 >/dev/null 2>&1; then echo '✓ Installed'; else echo '✗ Not installed'; fi)"; \
	else \
		echo "Applications check only available on macOS"; \
	fi
	@if command -v tmux >/dev/null 2>&1; then \
		echo "tmux:         ✓ Installed ($$(tmux -V))"; \
	else \
		echo "tmux:         ✗ Not installed"; \
	fi
