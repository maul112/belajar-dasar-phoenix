defmodule BelajarPhoenix.BlogFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `BelajarPhoenix.Blog` context.
  """

  @doc """
  Generate a content.
  """
  def content_fixture(attrs \\ %{}) do
    {:ok, content} =
      attrs
      |> Enum.into(%{
        body: "some body",
        title: "some title",
        views: 42
      })
      |> BelajarPhoenix.Blog.create_content()

    content
  end

  @doc """
  Generate a post.
  """
  def post_fixture(attrs \\ %{}) do
    {:ok, post} =
      attrs
      |> Enum.into(%{
        body: "some body",
        title: "some title"
      })
      |> BelajarPhoenix.Blog.create_post()

    post
  end

  @doc """
  Generate a unique category title.
  """
  def unique_category_title, do: "some title#{System.unique_integer([:positive])}"

  @doc """
  Generate a category.
  """
  def category_fixture(attrs \\ %{}) do
    {:ok, category} =
      attrs
      |> Enum.into(%{
        title: unique_category_title()
      })
      |> BelajarPhoenix.Blog.create_category()

    category
  end

  @doc """
  Generate a anjay.
  """
  def anjay_fixture(attrs \\ %{}) do
    {:ok, anjay} =
      attrs
      |> Enum.into(%{
        anjay: "some anjay"
      })
      |> BelajarPhoenix.Blog.create_anjay()

    anjay
  end
end
