alias Auction.Auction

items = [
  %{
    title: "Vintage Clock",
    description: "A beautiful vintage clock from the 1920s.",
    ends_at: ~U[2024-07-01 12:00:00Z]
  },
  %{
    title: "Antique Vase",
    description: "An exquisite antique vase from the Ming dynasty.",
    ends_at: ~U[2024-07-02 15:30:00Z]
  },
  %{
    title: "Rare Book",
    description: "A first edition of a rare book.",
    ends_at: ~U[2024-07-03 18:45:00Z]
  }
]

Enum.each(items, &Auction.create_item!/1)
