defmodule AuctionWeb.PageController do
  use AuctionWeb, :controller

  plug :put_layout, html: {AuctionWeb.Layouts, :logged_in}

  def home(conn, _params) do
    render(conn, :home)
  end
end
