defmodule StencilPrintCalibration.MixProject do
  use Mix.Project

  def project do
    [
      app: :stencil_print_calibration,
      version: "0.1.0",
      elixir: "~> 1.12",
      description: "Calculate a corrected stencil print size from a measured calibration ruler.",
      package: [
        files: ["lib", "mix.exs", "README.md", "LICENSE"],
        licenses: ["MIT"],
        links: %{"Tattoo Stencil Maker" => "https://tattoostencilmaker.art/tattoo-stencil-printing", "Source" => "https://github.com/airobushotpot/stencil-print-calibration"}
      ]
    ]
  end
end
