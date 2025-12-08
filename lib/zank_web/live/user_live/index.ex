defmodule ZankWeb.UserLive.Index do
  use ZankWeb, :live_view

  alias Zank.Users

  @impl true
  def render(assigns) do
    ~H"""
    <p>Hello</p>
    """
  end

  @impl true
  def mount(_params, _session, socket) do
    {:ok, socket}
  end

  @impl true
  def handle_event("delete", %{"id" => id}, socket) do
  end

  defp list_users() do
  end
end
