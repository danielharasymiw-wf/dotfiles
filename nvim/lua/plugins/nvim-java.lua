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
                    runtimes = {
                      {
                        name = "JavaSE-21",
                        path = "/usr/local/sdkman/candidates/java/21-amzn",
                      },
                    },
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
