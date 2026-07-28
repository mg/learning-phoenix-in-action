defmodule Auction.Auction do
  use Ash.Domain, otp_app: :auction, extensions: [AshPhoenix]

  resources do
    resource Auction.Auction.Item do
      define(:create_item, action: :create)
      define(:read_items, action: :read)
      define(:get_item_by_id, action: :read, get_by: [:id])
      define(:get_item_by, action: :get_item_by, args: [:attrs])
      define(:update_item, action: :update)
      define(:delete_item, action: :destroy)
    end
  end
end
