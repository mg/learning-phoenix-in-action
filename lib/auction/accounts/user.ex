defmodule Auction.Accounts.User do
  use Ash.Resource, otp_app: :auction, domain: Auction.Accounts, data_layer: AshPostgres.DataLayer

  postgres do
    table("users")
    repo(Auction.Repo)
  end

  actions do
    defaults([:read, :destroy])

    update :update do
      accept([:username, :email])
    end

    create :register do
      accept([:username, :email])

      argument :password, :string do
        allow_nil?(false)
        sensitive?(true)
        constraints(min_length: 8)
      end

      argument :password_confirmation, :string do
        allow_nil?(false)
        sensitive?(true)
      end

      validate(confirm(:password, :password_confirmation))

      change(fn changeset, _context ->
        case Ash.Changeset.get_argument(changeset, :password) do
          password when is_binary(password) ->
            Ash.Changeset.force_change_attribute(
              changeset,
              :password_hash,
              Bcrypt.hash_pwd_salt(password)
            )

          _ ->
            changeset
        end
      end)
    end
  end

  attributes do
    integer_primary_key(:id)

    attribute :username, :string do
      allow_nil?(false)
    end

    attribute :email, :string do
      allow_nil?(false)
    end

    attribute :password_hash, :string do
      allow_nil?(false)
      sensitive?(true)
      writable?(false)
    end

    create_timestamp(:created_at)
    update_timestamp(:updated_at)
  end

  identities do
    identity(:unique_username, [:username])
    identity(:unique_email, [:email])
  end
end
