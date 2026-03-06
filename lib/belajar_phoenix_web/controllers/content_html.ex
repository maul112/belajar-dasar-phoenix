defmodule BelajarPhoenixWeb.ContentHTML do
  use BelajarPhoenixWeb, :html

  embed_templates "content_html/*"

  @doc """
  Renders a content form.

  The form is defined in the template at
  content_html/content_form.html.heex
  """
  attr :changeset, Ecto.Changeset, required: true
  attr :action, :string, required: true
  attr :return_to, :string, default: nil

  def content_form(assigns)

  def list_category_opt(_changeset) do
    for cat <- BelajarPhoenix.Blog.list_categories(), do: [key: cat.title, value: cat.id]
  end
end
