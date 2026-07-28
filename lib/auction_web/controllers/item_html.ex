defmodule AuctionWeb.ItemHTML do
  use AuctionWeb, :html

  embed_templates "item_html/*"

  attr :form, :any, required: true
  attr :action, :string, required: true
  def item_form(assigns)
end
