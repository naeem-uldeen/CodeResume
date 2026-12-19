defmodule CircularBuffer.Buffer do
  defstruct capacity: 0, size: 0, queue: :queue.new()

  def new(capacity), do: %__MODULE__{capacity: capacity}

  def read(%__MODULE__{size: 0} = buffer), do: {{:error, :empty}, buffer}
  def read(%__MODULE__{} = buffer), do: {{:ok, oldest(buffer)}, discard(buffer)}

  def write(%__MODULE__{capacity: capacity, size: capacity} = buffer, _item),
    do: {{:error, :full}, buffer}
  def write(%__MODULE__{} = buffer, item), do: {:ok, insert(buffer, item)}

  def overwrite(%__MODULE__{capacity: capacity, size: capacity} = buffer, item),
    do: buffer |> discard() |> insert(item)
  def overwrite(%__MODULE__{} = buffer, item), do: insert(buffer, item)

  def clear(%__MODULE__{capacity: capacity}), do: new(capacity)

  defp oldest(%__MODULE__{queue: queue}), do: :queue.get(queue)

  defp discard(%__MODULE__{size: size, queue: queue} = buffer),
    do: %{buffer | size: size - 1, queue: :queue.drop(queue)}

  defp insert(%__MODULE__{size: size, queue: queue} = buffer, item),
    do: %{buffer | size: size + 1, queue: :queue.in(item, queue)}
end


defmodule CircularBuffer do
  alias CircularBuffer.Buffer

  def new(capacity), do: Agent.start_link(fn -> Buffer.new(capacity) end)

  def read(buffer), do: Agent.get_and_update(buffer, &Buffer.read/1)

  def write(buffer, item), do: Agent.get_and_update(buffer, &Buffer.write(&1, item))

  def overwrite(buffer, item), do: Agent.update(buffer, &Buffer.overwrite(&1, item))

  def clear(buffer), do: Agent.update(buffer, &Buffer.clear/1)
end
