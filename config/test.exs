import Config

config :auction, Auction.Repo,
  username: System.get_env("PGUSER", "postgres"),
  password: System.get_env("PGPASSWORD", "postgres"),
  hostname: System.get_env("PGHOST", "localhost"),
  database: "auction_test#{System.get_env("MIX_TEST_PARTITION")}",
  pool: Ecto.Adapters.SQL.Sandbox,
  pool_size: 10

import Config

# We don't run a server during test. If one is required,
# you can enable the server option below.
config :auction, AuctionWeb.Endpoint,
  http: [ip: {0, 0, 0, 0}, port: 4002],
  secret_key_base: "noXqK/y2ayg1M+3QBp9YZ2CJ7F6cG2Ij+0d2hMmDYw21Jo5gDO43L+lZZ29uCJ9B",
  server: false

# In test we don't send emails
config :auction, Auction.Mailer, adapter: Swoosh.Adapters.Test

# Disable swoosh api client as it is only required for production adapters
config :swoosh, :api_client, false

# Print only warnings and errors during test
config :logger, level: :warning

# Initialize plugs at runtime for faster test compilation
config :phoenix, :plug_init_mode, :runtime

# Enable helpful, but potentially expensive runtime checks
config :phoenix_live_view, enable_expensive_runtime_checks: true

# Sort query params output of verified routes for robust url comparisons
config :phoenix, sort_verified_routes_query_params: true
config :ash, policies: [show_policy_breakdowns?: true], disable_async?: true
