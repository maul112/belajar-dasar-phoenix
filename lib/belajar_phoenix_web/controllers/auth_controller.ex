defmodule BelajarPhoenixWeb.AuthController do
  use BelajarPhoenixWeb, :controller
  plug Ueberauth

  alias BelajarPhoenix.Accounts
  alias BelajarPhoenix.Token

  def callback(%{assigns: %{ueberauth_auth: auth}} = conn, _params) do
    IO.inspect(conn)

    user_params = %{
      name: auth.info.email,
      email: auth.info.email,
      age: 20
    }

    cek_user = Accounts.get_user_by_email!(user_params.email)

    token = Token.create_token(cek_user.id, user_params.email)
    if token do
      # IO.inspect("Token JWT : " <> token)
      {:ok, claims} = Token.verify_and_validate(token)
      if claims do
        IO.inspect(claims)
      end
    end

    if !cek_user do
      case Accounts.create_user(user_params) do
        {:ok, user} ->
          conn
          |> put_flash(:info, "Hi #{user.name}!")
          |> redirect(to: ~p"/")

        {:error, %Ecto.Changeset{} = _changeset} ->
          conn
          |> put_flash(:error, "Failed to authenticate.")
          |> redirect(to: ~p"/")
      end
    else
      conn
      |> put_flash(:info, "Anda sudah login")
      |> redirect(to: ~p"/")
    end
    # conn
    # |> put_flash(:info, "Successfully authenticated.")
    # |> redirect(to: ~p"/")
  end

  def callback(%{assigns: %{ueberauth_failure: _fails}} = conn, _params) do
    conn
    |> put_flash(:error, "Failed to authenticate.")
    |> redirect(to: ~p"/")
  end

  def delete(conn, _params) do
    conn
    |> put_flash(:info, "Anda telah berhasil keluar.")
    |> configure_session(drop: true) # Ini akan menghapus seluruh data session
    |> redirect(to: ~p"/")
  end
end
