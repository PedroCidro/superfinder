local home = os.getenv("HOME") or ""
local finder_base = home .. "/.local/share/finder-pages"

local function read_page_name(slot)
	local file = io.open(finder_base .. "/.names/" .. slot, "r")
	if not file then
		return "page-" .. slot
	end

	local name = file:read("*l")
	file:close()

	if name and name ~= "" then
		return name
	end

	return "page-" .. slot
end

local function finder_slot(cwd)
	return tostring(cwd):match("^" .. finder_base:gsub("([^%w])", "%%%1") .. "/([hjkl])$")
end

function Header:cwd()
	local max = self._area.w - self._right_width
	if max <= 0 then
		return ""
	end

	local cwd = tostring(self._current.cwd)
	local slot = finder_slot(cwd)
	local text

	if slot then
		text = read_page_name(slot)
	else
		text = ya.readable_path(cwd)
	end

	text = text .. self:flags()
	return ui.Span(ui.truncate(text, { max = max, rtl = true })):style(th.mgr.cwd)
end

function Header:redraw()
	if finder_slot(self._current.cwd) then
		local title = read_page_name(finder_slot(self._current.cwd))
		local line = ui.Line(ui.Span(title):style(th.mgr.cwd)):area(self._area)

		return { line:align(ui.Align.CENTER) }
	end

	local right = self:children_redraw(self.RIGHT)
	self._right_width = right:width()
	local left = self:children_redraw(self.LEFT)

	return {
		ui.Line(left):area(self._area),
		ui.Line(right):area(self._area):align(ui.Align.RIGHT),
	}
end
