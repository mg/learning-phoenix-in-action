defmodule AuctionWeb.UserHTML do
  use AuctionWeb, :html

  embed_templates "user_html/*"

  attr :form, :any, required: true
  attr :action, :string, required: true
  def user_form(assigns)
end
