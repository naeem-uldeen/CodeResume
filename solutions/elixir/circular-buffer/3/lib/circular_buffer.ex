defmodule CircularBuffer.Buffer do
  @enforce_keys [:capacity]
  defstruct [:capacity, size: 0, queue: :queue.new()]

  @type t :: %__MODULE__{capacity: pos_integer(), size: non_neg_integer(), queue: :queue.queue()}

  @spec new(pos_integer()) :: t()
  def new(capacity), do: %__MODULE__{capacity: capacity}

  @spec read(t()) :: {:ok, term(), t()} | {:error, :empty}
  def read(%__MODULE__{size: 0}), do: {:error, :empty}
  def read(%__MODULE__{} = buffer), do: {:ok, oldest(buffer), discard(buffer)}

  @spec write(t(), term()) :: {:ok, t()} | {:error, :full}
  def write(%__MODULE__{capacity: capacity, size: capacity}, _item), do: {:error, :full}
  def write(%__MODULE__{} = buffer, item), do: {:ok, insert(buffer, item)}

  @spec overwrite(t(), term()) :: t()
  def overwrite(%__MODULE__{capacity: capacity, size: capacity} = buffer, item),
    do: buffer |> discard() |> insert(item)
  def overwrite(%__MODULE__{} = buffer, item), do: insert(buffer, item)

  @spec clear(t()) :: t()
  def clear(%__MODULE__{capacity: capacity}), do: new(capacity)

  defp oldest(%__MODULE__{queue: queue}), do: :queue.get(queue)

  defp discard(%__MODULE__{size: size, queue: queue} = buffer),
    do: %{buffer | size: size - 1, queue: :queue.drop(queue)}

  defp insert(%__MODULE__{size: size, queue: queue} = buffer, item),
    do: %{buffer | size: size + 1, queue: :queue.in(item, queue)}
end


defmodule CircularBuffer do
  alias CircularBuffer.Buffer

  @spec new(pos_integer()) :: Agent.on_start()
  def new(capacity), do: Agent.start_link(fn -> Buffer.new(capacity) end)

  @spec read(Agent.agent()) :: {:ok, term()} | {:error, :empty}
  def read(buffer), do: Agent.get_and_update(buffer, &reply(Buffer.read(&1), &1))

  @spec write(Agent.agent(), term()) :: :ok | {:error, :full}
  def write(buffer, item), do: Agent.get_and_update(buffer, &reply(Buffer.write(&1, item), &1))

  @spec overwrite(Agent.agent(), term()) :: :ok
  def overwrite(buffer, item), do: Agent.update(buffer, &Buffer.overwrite(&1, item))

  @spec clear(Agent.agent()) :: :ok
  def clear(buffer), do: Agent.update(buffer, &Buffer.clear/1)

  defp reply({:ok, value, new_state}, _old_state), do: {{:ok, value}, new_state}
  defp reply({:ok, new_state}, _old_state), do: {:ok, new_state}
  defp reply({:error, _reason} = error, old_state), do: {error, old_state}
end
