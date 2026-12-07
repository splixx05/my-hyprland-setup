local M = {}

function M.count_keywords(keywords)
  local lower_kws = {}
  for i, kw in ipairs(keywords) do
    lower_kws[i] = string.lower(kw)
  end

  return function()
    local lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)
    local count = 0

    for _, line in ipairs(lines) do
      local lower_line = string.lower(line)
      for _, keyword in ipairs(lower_kws) do
        local init = 1
        while true do
          local start_idx, end_idx = string.find(lower_line, keyword, init, true)
          if not start_idx then
            break
          end
          count = count + 1
          init = end_idx + 1
        end
      end
    end

    return count
  end
end

function M.build_status_section(configs)
  local counters = {}
  for _, conf in ipairs(configs) do
    table.insert(counters, {
      get_count = M.count_keywords(conf.words),
      icon = conf.icon or "",
      hl = conf.hl and ("%#" .. conf.hl .. "#") or "",
    })
  end

  return function()
    local parts = {}

    for _, counter in ipairs(counters) do
      local count = counter.get_count()
      if count > 0 then
        table.insert(parts, counter.hl .. counter.icon .. count)
      end
    end

    if #parts == 0 then
      return ""
    end
    return table.concat(parts, "  ")
  end
end

return M
