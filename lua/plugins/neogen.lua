return {
  {
    "danymat/neogen",
    cmd = "Neogen",
    opts = {
      languages = {
        -- C#: use XML doc comments (/// <summary>) instead of the Doxygen default
        cs = { template = { annotation_convention = "xmldoc" } },
      },
    },
  },
}
