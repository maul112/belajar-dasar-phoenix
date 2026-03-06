defmodule BelajarPhoenix.Blog do
  @moduledoc """
  The Blog context.
  """

  import Ecto.Query, warn: false
  alias BelajarPhoenix.Repo

  alias BelajarPhoenix.Blog.Content

  @doc """
  Returns the list of contents.

  ## Examples

      iex> list_contents()
      [%Content{}, ...]

  """
  def list_contents do
    Content
    |> order_by(desc: :inserted_at)
    |> preload(:category)
    |> Repo.all()
  end

  @doc """
  Gets a single content.

  Raises `Ecto.NoResultsError` if the Content does not exist.

  ## Examples

      iex> get_content!(123)
      %Content{}

      iex> get_content!(456)
      ** (Ecto.NoResultsError)

  """
  def get_content!(id) do
    Content
    |> Repo.get!(id)
    |> Repo.preload(:category)
  end

  @doc """
  Creates a content.

  ## Examples

      iex> create_content(%{field: value})
      {:ok, %Content{}}

      iex> create_content(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_content(attrs) do
    %Content{}
    |> Content.changeset(attrs)
    |> Ecto.Changeset.put_change(:views, 0)
    |> Repo.insert()
  end

  @doc """
  Updates a content.

  ## Examples

      iex> update_content(content, %{field: new_value})
      {:ok, %Content{}}

      iex> update_content(content, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_content(%Content{} = content, attrs) do
    content
    |> Content.changeset(attrs)
    |> Repo.update()
  end

  @doc """
  Deletes a content.

  ## Examples

      iex> delete_content(content)
      {:ok, %Content{}}

      iex> delete_content(content)
      {:error, %Ecto.Changeset{}}

  """
  def delete_content(%Content{} = content) do
    Repo.delete(content)
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking content changes.

  ## Examples

      iex> change_content(content)
      %Ecto.Changeset{data: %Content{}}

  """
  def change_content(%Content{} = content, attrs \\ %{}) do
    Content.changeset(content, attrs)
  end

  alias BelajarPhoenix.Blog.Category

  @doc """
  Returns the list of categories.

  ## Examples

      iex> list_categories()
      [%Category{}, ...]

  """
  def list_categories do
    Repo.all(Category)
  end

  @doc """
  Gets a single category.

  Raises `Ecto.NoResultsError` if the Category does not exist.

  ## Examples

      iex> get_category!(123)
      %Category{}

      iex> get_category!(456)
      ** (Ecto.NoResultsError)

  """
  def get_category!(id), do: Repo.get!(Category, id)

  @doc """
  Creates a category.

  ## Examples

      iex> create_category(%{field: value})
      {:ok, %Category{}}

      iex> create_category(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_category(attrs) do
    %Category{}
    |> Category.changeset(attrs)
    |> Repo.insert()
  end

  @doc """
  Updates a category.

  ## Examples

      iex> update_category(category, %{field: new_value})
      {:ok, %Category{}}

      iex> update_category(category, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_category(%Category{} = category, attrs) do
    category
    |> Category.changeset(attrs)
    |> Repo.update()
  end

  @doc """
  Deletes a category.

  ## Examples

      iex> delete_category(category)
      {:ok, %Category{}}

      iex> delete_category(category)
      {:error, %Ecto.Changeset{}}

  """
  def delete_category(%Category{} = category) do
    Repo.delete(category)
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking category changes.

  ## Examples

      iex> change_category(category)
      %Ecto.Changeset{data: %Category{}}

  """
  def change_category(%Category{} = category, attrs \\ %{}) do
    Category.changeset(category, attrs)
  end

  alias BelajarPhoenix.Blog.Anjay

  @doc """
  Returns the list of anjays.

  ## Examples

      iex> list_anjays()
      [%Anjay{}, ...]

  """
  def list_anjays do
    Repo.all(Anjay)
  end

  @doc """
  Gets a single anjay.

  Raises `Ecto.NoResultsError` if the Anjay does not exist.

  ## Examples

      iex> get_anjay!(123)
      %Anjay{}

      iex> get_anjay!(456)
      ** (Ecto.NoResultsError)

  """
  def get_anjay!(id), do: Repo.get!(Anjay, id)

  @doc """
  Creates a anjay.

  ## Examples

      iex> create_anjay(%{field: value})
      {:ok, %Anjay{}}

      iex> create_anjay(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_anjay(attrs) do
    %Anjay{}
    |> Anjay.changeset(attrs)
    |> Repo.insert()
  end

  @doc """
  Updates a anjay.

  ## Examples

      iex> update_anjay(anjay, %{field: new_value})
      {:ok, %Anjay{}}

      iex> update_anjay(anjay, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_anjay(%Anjay{} = anjay, attrs) do
    anjay
    |> Anjay.changeset(attrs)
    |> Repo.update()
  end

  @doc """
  Deletes a anjay.

  ## Examples

      iex> delete_anjay(anjay)
      {:ok, %Anjay{}}

      iex> delete_anjay(anjay)
      {:error, %Ecto.Changeset{}}

  """
  def delete_anjay(%Anjay{} = anjay) do
    Repo.delete(anjay)
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking anjay changes.

  ## Examples

      iex> change_anjay(anjay)
      %Ecto.Changeset{data: %Anjay{}}

  """
  def change_anjay(%Anjay{} = anjay, attrs \\ %{}) do
    Anjay.changeset(anjay, attrs)
  end

  alias BelajarPhoenix.Blog.Post

  @doc """
  Returns the list of posts.

  ## Examples

      iex> list_posts()
      [%Post{}, ...]

  """
  def list_posts do
    Repo.all(Post)
  end

  @doc """
  Gets a single post.

  Raises `Ecto.NoResultsError` if the Post does not exist.

  ## Examples

      iex> get_post!(123)
      %Post{}

      iex> get_post!(456)
      ** (Ecto.NoResultsError)

  """
  def get_post!(id), do: Repo.get!(Post, id)

  @doc """
  Creates a post.

  ## Examples

      iex> create_post(%{field: value})
      {:ok, %Post{}}

      iex> create_post(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_post(attrs) do
    %Post{}
    |> Post.changeset(attrs)
    |> Repo.insert()
  end

  @doc """
  Updates a post.

  ## Examples

      iex> update_post(post, %{field: new_value})
      {:ok, %Post{}}

      iex> update_post(post, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_post(%Post{} = post, attrs) do
    post
    |> Post.changeset(attrs)
    |> Repo.update()
  end

  @doc """
  Deletes a post.

  ## Examples

      iex> delete_post(post)
      {:ok, %Post{}}

      iex> delete_post(post)
      {:error, %Ecto.Changeset{}}

  """
  def delete_post(%Post{} = post) do
    Repo.delete(post)
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking post changes.

  ## Examples

      iex> change_post(post)
      %Ecto.Changeset{data: %Post{}}

  """
  def change_post(%Post{} = post, attrs \\ %{}) do
    Post.changeset(post, attrs)
  end
end
