local status_fugitive, fugitive = pcall(require, "fugitive")
if not status_fugitive then
	return
end

fugitive.setup()
