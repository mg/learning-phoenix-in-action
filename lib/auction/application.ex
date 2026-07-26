defmodule Auction.Application do
  # See https://elixir.hexdocs.pm/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      Auction.Repo,
      AuctionWeb.Telemetry,
      {DNSCluster, query: Application.get_env(:auction, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: Auction.PubSub},
      # Start a worker by calling: Auction.Worker.start_link(arg)
      # {Auction.Worker, arg},
      # Start to serve requests, typically the last entry
      AuctionWeb.Endpoint
    ]

    # See https://elixir.hexdocs.pm/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: Auction.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    AuctionWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
