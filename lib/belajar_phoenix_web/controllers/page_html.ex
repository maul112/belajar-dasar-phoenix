defmodule BelajarPhoenixWeb.PageHTML do
  @moduledoc """
  This module contains pages rendered by PageController.

  See the `page_html` directory for all templates available.
  """
  use BelajarPhoenixWeb, :html

  embed_templates "page_html/*"

  attr :message, :string, required: true
  def kepala(assigns) do
    ~H"""
    <h1><%= @message %></h1>
    """
  end
end
