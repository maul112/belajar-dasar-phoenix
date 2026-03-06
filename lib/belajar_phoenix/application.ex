defmodule BelajarPhoenix.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      BelajarPhoenixWeb.Telemetry,
      BelajarPhoenix.Repo,
      {DNSCluster, query: Application.get_env(:belajar_phoenix, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: BelajarPhoenix.PubSub},
      # Start a worker by calling: BelajarPhoenix.Worker.start_link(arg)
      # {BelajarPhoenix.Worker, arg},
      # Start to serve requests, typically the last entry
      BelajarPhoenixWeb.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: BelajarPhoenix.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    BelajarPhoenixWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
