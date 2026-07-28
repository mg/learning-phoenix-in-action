defmodule AuctionWeb.UserController do
  use AuctionWeb, :controller
  import Phoenix.Component, only: [to_form: 1]

  alias Auction.Accounts

  def index(conn, _params) do
    users = Accounts.read_users!()
    render(conn, :index, users: users)
  end

  def show(conn, %{"id" => id}) do
    user = Accounts.get_user_by_id!(id)
    render(conn, :show, user: user)
  end

  def new(conn, _params) do
    form = Accounts.form_to_register_user()
    render(conn, :new, form: to_form(form))
  end

  def create(conn, %{"form" => params}) do
    form = Accounts.form_to_register_user()

    case AshPhoenix.Form.submit(form, params: params) do
      {:ok, user} ->
        conn
        |> put_flash(:info, "User registered successfully.")
        |> redirect(to: ~p"/users/#{user.id}")

      {:error, form} ->
        render(conn, :new, form: to_form(form))
    end
  end

  def edit(conn, %{"id" => id}) do
    user = Accounts.get_user_by_id!(id)
    form = Accounts.form_to_update_user(user)
    render(conn, :edit, form: to_form(form), user: user)
  end

  def update(conn, %{"id" => id, "form" => params}) do
    user = Accounts.get_user_by_id!(id)
    form = Accounts.form_to_update_user(user)

    case AshPhoenix.Form.submit(form, params: params) do
      {:ok, user} ->
        conn
        |> put_flash(:info, "User updated successfully.")
        |> redirect(to: ~p"/users/#{user.id}")

      {:error, form} ->
        render(conn, :edit, form: to_form(form), user: user)
    end
  end

  def delete(conn, %{"id" => id}) do
    user = Accounts.get_user_by_id!(id)
    :ok = Accounts.delete_user(user)

    conn
    |> put_flash(:info, "User deleted successfully.")
    |> redirect(to: ~p"/users")
  end
end
