defmodule Web.Router do
  @moduledoc """
  HTTP router for the Hedgehog trading bot.

  Exposes endpoints to interact with and monitor the trading bot.
  """

  use Plug.Router

  plug(Plug.Logger)
  plug(:match)
  plug(Plug.Parsers, parsers: [:json], json_decoder: Jason)
  plug(:dispatch)

  @doc """
  Health check endpoint.
  """
  get "/" do
    response = %{
      status: "ok",
      app: "hedgehog",
      message: "Hedgehog trading bot is running",
      timestamp: DateTime.utc_now() |> DateTime.to_iso8601()
    }

    conn
    |> put_resp_content_type("application/json")
    |> send_resp(200, Jason.encode!(response))
  end

  @doc """
  Health check endpoint.
  """
  get "/health" do
    response = %{
      status: "healthy",
      timestamp: DateTime.utc_now() |> DateTime.to_iso8601()
    }

    conn
    |> put_resp_content_type("application/json")
    |> send_resp(200, Jason.encode!(response))
  end

  @doc """
  Status endpoint - returns application status.
  """
  get "/status" do
    response = %{
      status: "running",
      app: "hedgehog",
      description: "Naive cryptocurrency trading bot",
      timestamp: DateTime.utc_now() |> DateTime.to_iso8601()
    }

    conn
    |> put_resp_content_type("application/json")
    |> send_resp(200, Jason.encode!(response))
  end

  # Catch-all route for unmatched requests
  match _ do
    response = %{
      error: "not_found",
      message: "The requested endpoint does not exist",
      available_endpoints: ["/", "/health", "/status"]
    }

    conn
    |> put_resp_content_type("application/json")
    |> send_resp(404, Jason.encode!(response))
  end
end
