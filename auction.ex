defmodule Auction.Item do
  defstruct [:id, :title, :description, :ends_at]
end

defmodule Auction do
  alias Auction.{FakeRepo, Item}

  @repo FakeRepo

  def list_times do
    @repo.all(Item)
  end

  def get_item(id) do
    @repo.get!(Item, id)
  end

  def get_item_by(attrs) do
    @repo.get_by(Item, attrs)
  end
end

defmodule Auction.FakeRepo do
  alias Auction.Item

  @items [
    %Item{id: 1, title: "Vintage Clock", description: "A beautiful vintage clock from the 1920s.", ends_at: ~N[2024-07-01 12:00:00]},
    %Item{id: 2, title: "Antique Vase", description: "An exquisite antique vase from the Ming dynasty.", ends_at: ~N[2024-07-02 15:30:00]},
    %Item{id: 3, title: "Rare Book", description: "A first edition of a rare book.", ends_at: ~N[2024-07-03 18:45:00]}
  ]

  def all(Item), do: @items

  def get!(Item, id) do
    case Enum.find(@items, fn(item) -> item.id == id end) do
      nil -> raise "Item not found"
      item -> item
    end
  end

  def get_by(Item, attrs) do
    Enum.find(@items, fn (item) ->
      Enum.all?(Map.keys(attrs), fn key ->
        Map.get(item, key) === Map.get(attrs, key)
      end)
    end)
  end
end
