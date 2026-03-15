local block_map = {
  objectifs = "objectifsbox",
  materiel = "materielbox",
  consigne = "consignebox",
  deroule = "deroulebox",
  attention = "attentionbox",
  astuce = "astucebox",
  definition = "definitionbox",
  exemple = "exemplebox",
  evaluation = "evaluationbox",
  retenir = "retenirbox",
  variante = "variantebox",
  prolongement = "prolongementbox",
  info = "infobox"
}

function Div(el)
  if FORMAT ~= "latex" then
    return nil
  end

  for class, env in pairs(block_map) do
    if el.classes:includes(class) then
      local begin_env = pandoc.RawBlock("latex", "\\begin{" .. env .. "}")
      local end_env   = pandoc.RawBlock("latex", "\\end{" .. env .. "}")
      local content = el.content
      local blocks = { begin_env }
      for _, b in ipairs(content) do
        table.insert(blocks, b)
      end
      table.insert(blocks, end_env)
      return blocks
    end
  end

  return nil
end