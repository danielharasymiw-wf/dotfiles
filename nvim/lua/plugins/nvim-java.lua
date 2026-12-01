-- First installed JDK 21 (sdkman or a macOS JDK), so the config works on any machine.
local jdk21
for _, pat in ipairs({
  "/usr/local/sdkman/candidates/java/21*",
  "~/.sdkman/candidates/java/21*",
  "/Library/Java/JavaVirtualMachines/*21*/Contents/Home",
}) do
  jdk21 = jdk21 or vim.fn.glob(vim.fn.expand(pat), false, true)[1]
end

return {
  -- Disable nvim-jdtls from LazyVim extras since nvim-java replaces it
  { "mfussenegger/nvim-jdtls", enabled = false },
  {
    "nvim-java/nvim-java",
    dependencies = {
      {
        "neovim/nvim-lspconfig",
        opts = {
          servers = {
            jdtls = {
              settings = {
                java = {
                  configuration = {
                    runtimes = jdk21 and { { name = "JavaSE-21", path = jdk21 } } or nil,
                  },
                },
              },
            },
          },
          setup = {
            jdtls = function()
              require("java").setup({
                root_markers = {
                  "settings.gradle",
                  "settings.gradle.kts",
                  "pom.xml",
                  "build.gradle",
                  "mvnw",
                  "gradlew",
                  "build.gradle",
                  "build.gradle.kts",
                },
              })
            end,
          },
        },
      },
    },
  },
}
