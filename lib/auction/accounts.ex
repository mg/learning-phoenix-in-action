defmodule Auction.Accounts do
  use Ash.Domain,
    otp_app: :auction,
    extensions: [AshPhoenix]

  resources do
    resource Auction.Accounts.User do
      define(:register_user, action: :register)
      define(:read_users, action: :read)
      define(:get_user_by_id, action: :read, get_by: [:id])
      define(:get_user_by_username, action: :read, get_by: [:username])
      define(:update_user, action: :update)
      define(:delete_user, action: :destroy)
    end
  end
end
