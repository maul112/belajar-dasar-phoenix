defmodule BelajarPhoenix.Token do
  use Joken.Config

  def token_config do
    default_claims(
      iss: "UpaTikPortal"
    )
  end

  def create_token(user_id, email) do
    extra_claims = %{
      "user_id" => user_id,
      "email" => email
    }

    case generate_and_sign(extra_claims) do
      {:ok, token, _claims} ->
        token

      {:error, _reason} ->
        nil
    end
  end
end
