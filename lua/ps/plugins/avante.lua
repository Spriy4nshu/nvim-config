local status, avante = pcall(require, "avante")
if not status then
	return
end

-- Available models for switching
local models = {
	"gemma3:12b",
	"mistral:7b", 
	"llama3.1:8b",
	"deepseek-r1:8b",
	"gpt-oss:20b",
	"qwen:7b",
}

local current_model_index = 1

-- Function to switch models
local function switch_model()
	current_model_index = current_model_index % #models + 1
	local new_model = models[current_model_index]
	
	-- Update the provider configuration
	local ok, avante_lib = pcall(require, "avante.api")
	if ok and avante_lib then
		-- Use the API to switch model
		avante_lib.switch_provider("ollama", { model = new_model })
	else
		-- Fallback: update the config directly
		require("avante.config").providers.ollama.model = new_model
	end
	
	-- Notify user
	vim.notify("Switched to model: " .. new_model, vim.log.levels.INFO)
end

-- Function to show current model
local function show_current_model()
	local current_model = models[current_model_index]
	vim.notify("Current model: " .. current_model, vim.log.levels.INFO)
end

avante.setup({
	-- Basic configuration
	provider = "ollama", -- Free local AI provider
	auto_suggestions = true,
	
	-- Providers configuration (2025 format)
	providers = {
		ollama = {
			endpoint = "http://localhost:11434",
			model = "llama3.1:8b", -- Default model, use <leader>am to switch
			timeout = 30000,
			extra_request_body = {
				options = {
					temperature = 0.1,
					num_ctx = 8192,
					keep_alive = "5m",
				},
			},
		},
		-- Backup providers (commented out, require API keys)
		-- claude = {
		-- 	endpoint = "https://api.anthropic.com",
		-- 	model = "claude-3-5-sonnet-20241022",
		-- 	extra_request_body = {
		-- 		temperature = 0,
		-- 		max_tokens = 4096,
		-- 	},
		-- },
		-- openai = {
		-- 	endpoint = "https://api.openai.com/v1",
		-- 	model = "gpt-4o",
		-- 	extra_request_body = {
		-- 		temperature = 0,
		-- 		max_completion_tokens = 8192,
		-- 	},
		-- },
	},

	-- Behaviour settings
	behaviour = {
		auto_suggestions = false,
		auto_set_highlight_group = true,
		auto_set_keymaps = true,
		auto_apply_diff_after_generation = false,
		support_paste_from_clipboard = false,
	},

	-- Mappings
	mappings = {
		diff = {
			ours = "co",
			theirs = "ct",
			all_theirs = "ca",
			both = "cb",
			cursor = "cc",
			next = "]x",
			prev = "[x",
		},
		suggestion = {
			accept = "<M-l>",
			next = "<M-]>",
			prev = "<M-[>",
			dismiss = "<C-]>",
		},
		jump = {
			next = "]]",
			prev = "[[",
		},
		submit = {
			normal = "<CR>",
			insert = "<C-s>",
		},
		sidebar = {
			apply_all = "A",
			apply_cursor = "a",
			switch_windows = "<Tab>",
			reverse_switch_windows = "<S-Tab>",
		},
	},

	-- Hints for better AI responses
	hints = { enabled = true },

	-- Windows configuration
	windows = {
		position = "right", -- the position of the sidebar
		wrap = true, -- similar to vim.o.wrap
		width = 30, -- default % based on available width
		sidebar_header = {
			align = "center", -- left, center, right for title
			rounded = true,
		},
	},

	-- Highlights configuration
	highlights = {
		diff = {
			current = "DiffText",
			incoming = "DiffAdd",
		},
	},
})

-- Set up key bindings after avante is loaded
vim.defer_fn(function()
	vim.keymap.set('n', '<leader>am', switch_model, { desc = 'Switch Avante model' })
	vim.keymap.set('n', '<leader>ai', show_current_model, { desc = 'Show current Avante model' })
end, 100)

-- Available models:
-- gemma3:12b - Google's Gemma 3 model, 12B parameters, good for general tasks
-- mistral:7b - Mistral's 7B model, excellent for code and reasoning
-- llama3.1:8b - Meta's Llama 3.1, 8B parameters, well-balanced performance (default)
-- deepseek-r1:8b - DeepSeek R1, 8B parameters, coding-focused with reasoning
-- gpt-oss:20b - Large 20B parameter model with enhanced capabilities
-- qwen:7b - Alibaba's Qwen, 7B parameters, good multilingual support
--
-- Use <leader>am to switch between models
-- Use <leader>ai to see current model
