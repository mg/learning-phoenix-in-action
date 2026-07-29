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

  def authenticate_user(username, password)
      when is_binary(username) and is_binary(password) do
    case get_user_by_username(username) do
      {:ok, user} ->
        if Bcrypt.verify_pass(password, user.password_hash) do
          {:ok, user}
        else
          :error
        end

      {:error, _error} ->
        # Performs a dummy hash check to reduce username-enumeration
        # timing differences.
        Bcrypt.no_user_verify()
        :error
    end
  end
end
