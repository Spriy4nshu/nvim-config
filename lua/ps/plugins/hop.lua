local status_hop, hop = pcall(require, "hop")
if not status_hop then
	return
end

-- Setup Hop
hop.setup({ keys = "etovxqpdygfblzhckisuran" })
