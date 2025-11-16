defmodule ZankWeb.PageController do
  use ZankWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
