-- Runs Pandoc citeproc first, then automatically bolds "Aiden Wang" inside #refs.

local function is_target_name(a, b)
  local a_clean = a:gsub("[%.,;:]+$", "")
  local b_clean, b_punct = b:match("^(.-)([%.,;:]*)$")
  local pair = a_clean .. " " .. b_clean
  if pair == "Aiden Wang"
     or pair == "A. Wang"
     or pair == "Wang, Aiden"
     or pair == "Wang, A"
  then
    return b_clean, b_punct
  end
  return nil, nil
end

local function highlight_inlines(inlines)
  local result = pandoc.List()
  local i = 1
  while i <= #inlines do
    local el1 = inlines[i]
    local el2 = inlines[i + 1]
    local el3 = inlines[i + 2]

    if el1 and el1.t == "Str"
       and el2 and el2.t == "Space"
       and el3 and el3.t == "Str"
    then
      local b_clean, b_punct = is_target_name(el1.text, el3.text)
      if b_clean then
        result:insert(pandoc.Strong({
          pandoc.Str(el1.text),
          pandoc.Space(),
          pandoc.Str(b_clean)
        }))
        if b_punct and #b_punct > 0 then
          result:insert(pandoc.Str(b_punct))
        end
        i = i + 3
      else
        result:insert(el1)
        i = i + 1
      end
    else
      result:insert(el1)
      i = i + 1
    end
  end
  return result
end

function Pandoc(doc)
  doc = pandoc.utils.citeproc(doc)
  return doc:walk({
    Div = function(el)
      if el.identifier == "refs" then
        return el:walk({ Inlines = highlight_inlines })
      end
      return nil
    end
  })
end
