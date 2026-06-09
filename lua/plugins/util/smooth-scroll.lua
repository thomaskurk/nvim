return {
    "declancm/cinnamon.nvim",
    version = "*",
    opts = {
        keymaps = {
            basic = true,  -- Enables <C-d>, <C-u>, etc.
            extra = true,  -- Enables gg, G, j, k, etc.
        },
    },
    options = {
        delay = 1,
        step_size = {
            vertical = 1,
            horizantol = 1,
        },
        max_delta = {
            time = 200,
        },
    },
}
