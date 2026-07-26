defmodule Auction.Auction.Item do
  use Ash.Resource, otp_app: :auction, domain: Auction.Auction, data_layer: AshPostgres.DataLayer

  postgres do
    table("auction_items")
    repo(Auction.Repo)
  end

  actions do
    defaults([:create, :read, :update, :destroy])
    default_accept([:title, :description, :ends_at])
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
