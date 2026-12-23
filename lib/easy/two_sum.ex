# 1. problem

defmodule TwoSumSolution do
  @spec two_sum(nums :: [integer], target :: integer) :: [integer] | nil
  def two_sum(nums, target), do: find(nums, %{}, target, 0)

  @spec find(
          nums :: [integer],
          map :: %{optional(integer()) => integer()},
          target :: integer,
          i :: non_neg_integer
        ) :: [integer] | nil
  defp find([], _map, _target, _i), do: nil

  defp find([h | t], map, target, i) do
    case Map.get(map, target - h) do
      nil -> find(t, Map.put(map, h, i), target, i + 1)
      j -> [j, i]
    end
  end
end
