return {
  settings = {
    basedpyright = {
      disableOrganizeImports = true, -- ruff does it
      analysis = {
        typeCheckingMode = "standard",
        autoImportCompletions = true,
        diagnosticMode = "openFilesOnly",
        inlayHints = { callArgumentNames = true },
      },
    },
  },
}
