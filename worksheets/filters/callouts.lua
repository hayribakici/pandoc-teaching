
-- Lua filter for creating boxes around callout sections in Markdown.
-- Copyright (C) 2025 Onur Hayri Bakici, released under MIT license

local utils = require("utils")

local M = {}

local function isempty(s)
    return s == nil or s == ''
end

local function sublist(list, startPos, endPos)
    local sub = {}
    local len = #list

    -- Default to the length of the list if endPosition is nil
    endPos = endPos or len

    if startPos > endPos then
        return sub
    end

    if startPos > len or endPos > len then
        return sub
    end

    for i = startPos, endPos do
        table.insert(sub, list[i])
    end

    return sub
end

local function find_element_at(pandoc_list, pred)
    for i, el in ipairs(pandoc_list) do
        if pred(el) then
            return i
        end
    end

    return -1
end

-- Returns the stringified first line and the rest
-- of the BlockQuote
local function split_to_first_line_and_rest(elem)
    if #elem.content == 0 then
        return '', nil
    end

    local firstParagraph = elem.c[1]

    if firstParagraph.t == "Para" then
        local paragraphContent = firstParagraph.c
        local indexSoftBreak = find_element_at(paragraphContent, function(item)
            return item and (
                item.tag == 'SoftBreak' or item.tag == 'LineBreak'
            )
        end)

        local rest = pandoc.List:new()

        if indexSoftBreak == -1 then
            rest:extend(sublist(elem.c, 2))
            return utils.stringify(paragraphContent), rest
        end

        local firstLine = pandoc.utils.stringify(
            sublist(paragraphContent, 1, indexSoftBreak - 1)
        )

        rest:insert(pandoc.Para(sublist(paragraphContent, indexSoftBreak + 1))
        )

        rest:extend(sublist(elem.c, 2))

        return firstLine, rest
    end

    return '', nil
end

-- Returns the given admonition class and title, if applicable
local function split_admonition_class_and_title(input)
    local pattern = "^(%[!([%w_-]+)%])"
    local full, textBetween = input:match(pattern)

    if textBetween then
        local title = input:sub(#full + 1):gsub("^%s+", "")
        return textBetween, title
    end

    return nil, nil
end

local function process(div)
    -- Only proceed if a BlockQuote is given
    if div.t ~= 'BlockQuote' then return nil end

    local firstLine, rest = split_to_first_line_and_rest(div)
    local class, title = split_admonition_class_and_title(firstLine)

    -- Preserve ordinary blockquotes
    if isempty(class) then
        return nil
    end

    local args = utils.typst_string(class:lower())

    if not isempty(title) then
        args = args .. ", title: " .. utils.typst_string(title)
    end

    local result = {
        utils.typst("#callout(%s)[", args)
    }

    local content = rest or {}

    for i = 1, #content do
        table.insert(result, content[i])
    end

    table.insert(result, utils.typst("]"))

    return result
end

M.BlockQuote = process

return M
