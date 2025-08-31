defmodule Tons.Repo.Migrations.CreateSets do
  use Ecto.Migration

  def change do
    create table(:sets) do
      add :set_number, :integer
      add :reps, :integer
      add :weight_kg, :decimal
      add :rest_seconds, :integer
      add :completed_at, :naive_datetime
      add :notes, :string

      add :effort, :string
      add :status, :string
      add :form, :string
      add :physical_state, :string

      timestamps(type: :utc_datetime)
    end
  end
end
