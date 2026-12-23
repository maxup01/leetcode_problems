defmodule TwoSumSolution do
  @spec two_sum(nums :: [integer], target :: integer) :: [integer] | nil
  def two_sum(nums, target), do: find(nums, target, 0)

  defp find([], _target, _i), do: nil
  defp find([_last], _target, _i), do: nil

  defp find([h | t], target, i) do
    case find_in_tail(t, target - h, i + 1) do
      nil -> find(t, target, i + 1)
      j -> [i, j]
    end
  end

  defp find_in_tail([], _target, _j), do: nil
  defp find_in_tail([h | _t], target, j) when h == target, do: j
  defp find_in_tail([_h | t], target, j), do: find_in_tail(t, target, j + 1)
end
