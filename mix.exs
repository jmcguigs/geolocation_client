defmodule GeolocationClient.MixProject do
  use Mix.Project

  @version "0.1.0"
  @source_url "https://github.com/jmcguigs/geolocation_client"
  @description "Elixir client for Google Geolocation and Elevation APIs"

  def project do
    [
      app: :geolocation_client,
      version: @version,
      elixir: "~> 1.18",
      start_permanent: Mix.env() == :prod,
      deps: deps(),
      description: @description,
      package: package(),
      docs: docs(),
      name: "GeolocationClient",
      source_url: @source_url
    ]
  end

  # Run "mix help compile.app" to learn about applications.
  def application do
    [
      extra_applications: [:logger]
    ]
  end

  # Run "mix help deps" to learn about dependencies.
  defp deps do
    [
      {:req, "~> 0.5"},
      {:ex_doc, "~> 0.31", only: :dev, runtime: false}
    ]
  end

  defp package do
    [
      maintainers: ["jmcguigs"],
      licenses: ["MIT"],
      links: %{
        "GitHub" => @source_url
      },
      files: ~w(lib .formatter.exs mix.exs README.md LICENSE)
    ]
  end

  defp docs do
    [
      main: "GeolocationClient",
      source_url: @source_url,
      extras: ["README.md"]
    ]
  end
end
