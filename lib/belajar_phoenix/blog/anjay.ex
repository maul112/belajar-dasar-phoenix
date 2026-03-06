defmodule BelajarPhoenix.Blog.Anjay do
  use Ecto.Schema
  import Ecto.Changeset

  schema "anjays" do
    field :anjay, :string

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(anjay, attrs) do
    anjay
    |> cast(attrs, [:anjay])
    |> validate_required([:anjay])
  end
end
