defmodule Tons.Set do
  use Ecto.Schema
  import Ecto.Changeset

  schema "sets" do
    field :set_number, :integer
    field :reps, :integer
    field :weight_kg, :decimal
    field :rest_seconds, :integer
    field :completed_at, :naive_datetime
    field :notes, :string

    field :effort, Ecto.Enum, values: [:easy, :moderate, :hard, :failure, :rpe_6, :rpe_7, :rpe_8, :rpe_9, :rpe_10]
    field :status, Ecto.Enum, values: [:complete, :failed, :partial, :skipped]
    field :form, Ecto.Enum, values: [:good, :poor, :average, :perfect]
    field :physical_state, Ecto.Enum, values: [:fresh, :fatigued, :pumped, :tight]

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(set, attrs) do
    set
    |> cast(attrs, [:set_number, :reps, :weight_kg, :rest_seconds, :completed_at, :notes,
                    :effort, :status, :form, :physical_state])
    |> validate_required([:set_number, :reps, :weight_kg])
    |> validate_number(:set_number, greater_than: 0, less_than: 100)
    |> validate_number(:reps, greater_than: 0, less_than: 1000)
    |> validate_number(:weight_kg, greater_than: 0, less_than: 3000)
    |> validate_number(:rest_seconds, greater_than_or_equal_to: 0, less_than: 30000)
  end
end
