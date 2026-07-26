defmodule Auction.Auction do
  use Ash.Domain,
    otp_app: :auction

  resources do
    resource(Auction.Auction.Item)
  end
end
