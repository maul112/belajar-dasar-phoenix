defmodule BelajarPhoenix.Blog.Content do
  use Ecto.Schema
  import Ecto.Changeset

  alias BelajarPhoenix.Blog.Category

  schema "contents" do
    field :title, :string
    field :body, :string
    field :views, :integer

    belongs_to :category, Category

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(content, attrs) do
    content
    |> cast(attrs, [:title, :body, :views, :category_id])
    |> validate_required([:title, :body])
  end
end
