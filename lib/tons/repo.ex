defmodule Tons.Repo do
  use Ecto.Repo,
    otp_app: :tons,
    adapter: Ecto.Adapters.Postgres
end
