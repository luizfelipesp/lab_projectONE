defmodule BoutiqueInventory do
  def sort_by_price(inventory) do
    Enum.sort_by(inventory, & &1.price, :asc)
  end

  def with_missing_price(inventory) do
    Enum.filter(inventory, fn x -> is_nil(x.price) end)
  end

  def update_names(inventory, old_word, new_word) do
    Enum.map(inventory, fn x ->
      case x.name =~ old_word do
        true -> %{x | name: String.replace(x.name, old_word, new_word)}
        _ -> x
      end
    end)
  end

  def increase_quantity(item, count) do
    quantity_increase_by_count =
      Enum.into(item.quantity_by_size, %{}, fn {k, v} -> {k, v + count} end)

    %{item | quantity_by_size: quantity_increase_by_count}
  end

  def total_quantity(item) do
    Enum.reduce(item.quantity_by_size, 0, fn {_k, v}, acc -> v + acc end)
  end
end
