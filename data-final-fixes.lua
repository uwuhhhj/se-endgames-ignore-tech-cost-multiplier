local function infinite_tech_ignore_cost()
    for _, tech in pairs(data.raw["technology"]) do
        if tech.max_level == "infinite" then
            tech.ignore_tech_cost_multiplier = true
        end
    end
end

local function set_infinite_tech_costs()
    local formula = "min(1000 + (L - 1) * 1000, 100000)"

    for _, tech in pairs(data.raw["technology"]) do
        if tech.max_level == "infinite" then
            if tech.unit ~= nil then
                tech.unit.count = nil
                tech.unit.count_formula = formula
            elseif tech.research_unit_count_formula ~= nil or tech.research_unit_count ~= nil
                or tech.research_unit_ingredients ~= nil then
                tech.research_unit_count = nil
                tech.research_unit_count_formula = formula
            end
        end
    end
end

local function mark_all_requirements(tech_name)
    if string.len(tech_name) == 0 then
        return
    end

    local to_mark = { tech_name }
    local to_mark_later = {}
    while #to_mark > 0 do
        for _, tech in ipairs(to_mark) do
            local proto = data.raw["technology"][tech]
            proto.ignore_tech_cost_multiplier = true
            if proto.prerequisites ~= nil then
                for _, requirement in pairs(proto.prerequisites) do
                    table.insert(to_mark_later, requirement)
                end
            end
        end

        to_mark = to_mark_later
        to_mark_later = {}
    end
end

local function process_list(proto_list)
    local current_init = 1
    while string.len(proto_list) >= current_init do
        local pos = string.find(proto_list, ";", current_init, true)
        if pos == nil then
            mark_all_requirements(string.sub(proto_list, current_init))
            break
        end

        mark_all_requirements(string.sub(proto_list, current_init, pos - 1))
        current_init = pos + 1
    end
end

if settings.startup["select-ignore-tech-cost-multiplier-infinite-research"].value then
    infinite_tech_ignore_cost()
    set_infinite_tech_costs()
end

process_list(settings.startup["select-ignore-tech-cost-multiplier-list"].value)
