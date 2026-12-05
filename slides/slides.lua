function Div(el)
    local layouts = {
        "board-right",
        "board-left",
        "board-bottom",
        "board-full"
    }

    for _, layout in ipairs(layouts) do
        if el.classes:includes(layout) then
            el.classes:insert("r-stretch")
            return el
        end
    end
end
