defmodule BelajarPhoenixWeb.PostController do
  use BelajarPhoenixWeb, :controller

  # Tambahkan fungsi minimal agar tidak error saat diakses
  def index(conn, _params) do
    text(conn, "Halaman Post")
  end
end
