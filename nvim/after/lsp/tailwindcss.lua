return {
  settings = {
    tailwindCSS = {
      classAttributes = { "class", "className", "class:list", "classList", "ngClass" },
      experimental = { classRegex = { { "cva\\(([^)]*)\\)", "[\"'`]([^\"'`]*).*?[\"'`]" }, { "cn\\(([^)]*)\\)", "[\"'`]([^\"'`]*).*?[\"'`]" } } },
    },
  },
}
