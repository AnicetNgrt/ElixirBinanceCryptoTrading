defmodule Web.Application do
  @moduledoc """
  The Web Application module.

  Starts the HTTP server to expose the trading bot via HTTP endpoints.
  """

  use Application

  @impl true
  def start(_type, _args) do
    port = Application.get_env(:web, :port, 4000)

    children = [
      {Plug.Cowboy, scheme: :http, plug: Web.Router, options: [port: port, ip: {0, 0, 0, 0}]}
    ]

    opts = [strategy: :one_for_one, name: Web.Supervisor]
    Supervisor.start_link(children, opts)
  end
end
