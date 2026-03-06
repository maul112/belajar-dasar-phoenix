defmodule BelajarPhoenixWeb.PageController do
  use BelajarPhoenixWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end

  def index(conn, %{"message" => message}) do
    render(conn, :index, message: message)
  end
end
