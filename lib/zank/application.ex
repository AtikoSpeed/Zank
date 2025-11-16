defmodule Zank.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      ZankWeb.Telemetry,
      {DNSCluster, query: Application.get_env(:zank, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: Zank.PubSub},
      # Start a worker by calling: Zank.Worker.start_link(arg)
      # {Zank.Worker, arg},
      # Start to serve requests, typically the last entry
      ZankWeb.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: Zank.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    ZankWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
