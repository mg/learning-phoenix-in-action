defmodule AuctionWeb.Plugs.Authenticator do
  import Plug.Conn
  import Phoenix.Controller

  use AuctionWeb, :verified_routes
  alias Auction.Accounts

  def init(opts), do: opts

  def call(conn, _opts) do
    conn
    |> get_session(:user_id)
    |> case do
      nil ->
        conn
        |> redirect(to: ~p"/login")
        |> halt()

      user_id ->
        case Accounts.get_user_by_id(user_id) do
          {:ok, user} ->
            assign(conn, :current_user, user)

          {:error, _error} ->
            conn
            |> configure_session(drop: true)
            |> redirect(to: ~p"/login")
            |> halt()
        end
    end
  end
end
