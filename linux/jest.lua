-- Run tests explicitly. Saving a file should not execute project code.
return {
  "nvim-neotest/neotest",
  dependencies = { "nvim-neotest/neotest-jest" },
  opts = { adapters = { ["neotest-jest"] = {} } },
}
