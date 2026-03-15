local function latex_escape(str)
  str = str:gsub("\\", "\\textbackslash{}")
  str = str:gsub("([{}%%&_#])", "\\%1")
  str = str:gsub("%^", "\\textasciicircum{}")
  str = str:gsub("~", "\\textasciitilde{}")
  return str
end

local function stringify_inlines(inlines)
  return latex_escape(pandoc.utils.stringify(inlines))
end

local function stringify_blocks(blocks)
  return latex_escape(pandoc.utils.stringify(blocks))
end

local function make_colspec(n)
  local cols = {}
  for _ = 1, n do
    table.insert(cols, "X[l]")
  end
  return table.concat(cols, " ")
end

function Table(tbl)
  if FORMAT ~= "latex" then
    return nil
  end

  local headers = {}
  for _, cell in ipairs(tbl.head.rows[1].cells) do
    table.insert(headers, stringify_blocks(cell.contents))
  end

  local rows = {}
  for _, body in ipairs(tbl.bodies) do
    for _, row in ipairs(body.body) do
      local cells = {}
      for _, cell in ipairs(row.cells) do
        table.insert(cells, stringify_blocks(cell.contents))
      end
      table.insert(rows, cells)
    end
  end

  local ncols = #headers
  local colspec = make_colspec(ncols)

  local out = {}
  table.insert(out, "\\begin{tablebox}")
  table.insert(out, "\\begin{tblr}{")
  table.insert(out, "  width=\\linewidth,")
  table.insert(out, "  colspec={" .. colspec .. "},")
  table.insert(out, "  row{1}={bg=TableHeaderBg, fg=TableHeaderText, font=\\bfseries},")
  table.insert(out, "  row{even}={bg=TableEven},")
  table.insert(out, "  row{odd}={bg=white},")
  table.insert(out, "  hlines,")
  table.insert(out, "  vlines")
  table.insert(out, "}")

  table.insert(out, table.concat(headers, " & ") .. " \\\\")
  for _, row in ipairs(rows) do
    table.insert(out, table.concat(row, " & ") .. " \\\\")
  end

  table.insert(out, "\\end{tblr}")
  table.insert(out, "\\end{tablebox}")

  return pandoc.RawBlock("latex", table.concat(out, "\n"))
end