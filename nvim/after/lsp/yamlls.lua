local ok, schemastore = pcall(require, "schemastore")
return {
  settings = {
    yaml = {
      keyOrdering = false,
      schemaStore = { enable = false, url = "" }, -- use SchemaStore.nvim instead
      schemas = ok and schemastore.yaml.schemas() or nil,
    },
  },
}
