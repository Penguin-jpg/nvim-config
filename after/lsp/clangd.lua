return {
  capabilities = {
    offsetEncoding = "utf-8",
  },
  cmd = {
    "clangd",
    "--background-index",
    "-j=4",
    "--clang-tidy",
    "--all-scopes-completion",
    "--header-insertion=iwyu",
    "--completion-style=detailed",
    "--function-arg-placeholders=0",
    "--fallback-style=LLVM",
  },
  init_options = {
    clangdFileStatus = true,
    usePlaceholders = false,
    completeUnimported = true,
  },
  on_attach = function(client, bufnr)
    --prevent from attaching multiple times
    local clients = vim.lsp.get_clients { bufnr = bufnr, name = "clangd" }
    -- if more than one clangd attached
    if #clients > 1 then
      for _, other_client in ipairs(clients) do
        -- project root first
        if other_client.config.root_dir == nil and client.config.root_dir ~= nil then
          other_client:stop()
        elseif client.config.root_dir == nil then
          client.stop()
          return
        end
      end
    end

    require "clangd_extensions"
  end,
}
