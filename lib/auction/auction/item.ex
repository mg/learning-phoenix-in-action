defmodule Auction.Auction.Item do
  use Ash.Resource, otp_app: :auction, domain: Auction.Auction, data_layer: AshPostgres.DataLayer

  require Ash.Query

  postgres do
    table("auction_items")
    repo(Auction.Repo)
  end

  actions do
    defaults([:create, :read, :update, :destroy])
    default_accept([:title, :description, :ends_at])

    read :get_item_by do
      get?(true)

      argument :attrs, :map do
        allow_nil?(false)
      end

      prepare(fn query, _context ->
        attrs = Ash.Query.get_argument(query, :attrs)
        Ash.Query.filter(query, ^attrs)
      end)
    end
  end

  attributes do
    uuid_primary_key(:id)

    attribute :title, :string do
      allow_nil?(false)
    end

    attribute(:description, :string)
    attribute(:ends_at, :utc_datetime)

    create_timestamp(:created_at)
    update_timestamp(:updated_at)
  end
end
