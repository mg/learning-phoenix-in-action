defmodule AuctionWeb.SessionController do
  use AuctionWeb, :controller

  import Phoenix.Component, only: [to_form: 2]

  alias Auction.Accounts

  def new(conn, _params) do
    form = to_form(%{"username" => ""}, as: :session)
    render(conn, :new, form: form)
  end

  def create(conn, %{
        "session" => %{"username" => username, "password" => password}
      }) do
    case Accounts.authenticate_user(username, password) do
      {:ok, user} ->
        conn
        |> configure_session(renew: true)
        |> put_session(:user_id, user.id)
        |> put_flash(:info, "Logged in successfully.")
        |> redirect(to: ~p"/")

      :error ->
        form =
          to_form(
            %{"username" => username},
            as: :session,
            errors: [username: {"Invalid username or password", []}]
          )

        conn
        |> put_status(:unauthorized)
        |> render(:new, form: form)
    end
  end

  def delete(conn, _params) do
    conn
    |> configure_session(drop: true)
    |> put_flash(:info, "Logged out successfully.")
    |> redirect(to: ~p"/")
  end
end
