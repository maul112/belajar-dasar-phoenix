defmodule BelajarPhoenix.Repo.Migrations.CreateAnjays do
  use Ecto.Migration

  def change do
    create table(:anjays) do
      add :anjay, :string

      timestamps(type: :utc_datetime)
    end
  end
end
