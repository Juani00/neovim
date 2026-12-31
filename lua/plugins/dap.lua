
-- =========================================================
-- DEBUGGING: N-VIM DAP
-- =========================================================

return {
    {
        "mfussenegger/nvim-dap",

        dependencies = {
            "rcarriga/nvim-dap-ui",
            "nvim-neotest/nvim-nio",
        },

        config = function()
            local dap = require("dap")
            local dapui = require("dapui")

            -- =================================================
            -- 01. DEBUG ADAPTER: GDB
            -- =================================================

            dap.adapters.cppdbg = {
                id = "cppdbg",
                type = "executable",

                command = vim.fn.expand(
                    "~/.local/opt/cpptools/extension/debugAdapters/bin/OpenDebugAD7"
                ),

                options = {
                    detached = false,
                },
            }

            -- =================================================
            -- 02. DEBUG UI
            -- =================================================

            dapui.setup()

            -- Open UI when debugging starts
            dap.listeners.after.event_initialized["dapui_config"] = function()
                dapui.open()
            end

            -- Close UI when debugging ends
            dap.listeners.before.event_terminated["dapui_config"] = function()
                dapui.close()
            end

            dap.listeners.before.event_exited["dapui_config"] = function()
                dapui.close()
            end

            -- =================================================
            -- 03. KEYMAPS
            -- =================================================

            vim.keymap.set("n", "<F5>", dap.continue, {
                desc = "Debug: Start / Continue",
            })

            vim.keymap.set("n", "<F10>", dap.step_over, {
                desc = "Debug: Step Over",
            })

            vim.keymap.set("n", "<F11>", dap.step_into, {
                desc = "Debug: Step Into",
            })

            vim.keymap.set("n", "<F12>", dap.step_out, {
                desc = "Debug: Step Out",
            })

            vim.keymap.set("n", "<leader>db", dap.toggle_breakpoint, {
                desc = "Debug: Toggle Breakpoint",
            })

            vim.keymap.set("n", "<leader>dB", function()
                dap.set_breakpoint(vim.fn.input("Breakpoint condition: "))
            end, {
                desc = "Debug: Conditional Breakpoint",
            })

            vim.keymap.set("n", "<leader>du", dapui.toggle, {
                desc = "Debug: Toggle UI",
            })

            vim.keymap.set("n", "<leader>dx", dap.terminate, {
                desc = "Debug: Terminate",
            })
        end,
    },
}

