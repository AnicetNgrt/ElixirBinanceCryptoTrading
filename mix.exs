defmodule Hedgehog.MixProject do
  use Mix.Project

  def project do
    [
      apps_path: "apps",
      version: "0.1.0",
      start_permanent: Mix.env() == :prod,
      deps: deps()
    ]
  end

  # Dependencies listed here are available only for this
  # project and cannot be accessed from applications inside
  # the apps folder.
  #
  # Run "mix help deps" for examples and options.
  defp deps do
    [
      # Override old dependencies to get OTP 28 compatibility
      {:hackney, "~> 1.25", override: true},
      {:ssl_verify_fun, "~> 1.1.7", override: true},
      {:certifi, "~> 2.14", override: true},
      {:parse_trans, "~> 3.4", override: true}
    ]
  end
end
