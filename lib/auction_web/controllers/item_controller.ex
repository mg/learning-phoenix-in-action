defmodule AuctionWeb.ItemController do
  use AuctionWeb, :controller
  import Phoenix.Component, only: [to_form: 1]

  alias Auction.Auction

  plug :put_layout, html: {AuctionWeb.Layouts, :logged_in}

  def index(conn, _params) do
    items = Auction.read_items!()
    render(conn, :index, items: items)
  end

  def show(conn, %{"id" => id}) do
    item = Auction.get_item_by_id!(id)
    render(conn, :show, item: item)
  end

  def new(conn, _params) do
    form = Auction.form_to_create_item()
    render(conn, :new, form: to_form(form))
  end

  def create(conn, %{"form" => params}) do
    form = Auction.form_to_create_item()

    case AshPhoenix.Form.submit(form, params: params) do
      {:ok, item} ->
        conn
        |> put_flash(:info, "Item created successfully.")
        |> redirect(to: ~p"/items/#{item.id}")

      {:error, form} ->
        render(conn, :new, form: to_form(form))
    end
  end

  def edit(conn, %{"id" => id}) do
    item = Auction.get_item_by_id!(id)
    form = Auction.form_to_update_item(item)
    render(conn, :edit, form: to_form(form), item: item)
  end

  def update(conn, %{"id" => id, "form" => params}) do
    item = Auction.get_item_by_id!(id)
    form = Auction.form_to_update_item(item)

    case AshPhoenix.Form.submit(form, params: params) do
      {:ok, item} ->
        conn
        |> put_flash(:info, "Item updated successfully.")
        |> redirect(to: ~p"/items/#{item.id}")

      {:error, form} ->
        render(conn, :edit, form: to_form(form), item: item)
    end
  end

  def delete(conn, %{"id" => id}) do
    item = Auction.get_item_by_id!(id)
    :ok = Auction.delete_item(item)

    conn
    |> put_flash(:info, "Item deleted successfully.")
    |> redirect(to: ~p"/items")
  end
end
