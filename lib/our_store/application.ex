defmodule OurStore.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      {OurStore.CartSupervisor, []},
      {OurStore.VisitorTracker, []}
      # Alternatively, when there's no need to pass arguments to the child process, we can simply specify the module name without the tuple syntax. This is a shorthand that tells the supervisor to call the start_link function of the specified module with no arguments.
      # OurStore.CartSupervisor,
      # OurStore.VisitorTracker
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: OurStore.Supervisor]
    Supervisor.start_link(children, opts)
  end
end
