# 14. problem

defmodule LongestCommonPrefix do
  @spec longest_common_prefix(strs :: [String.t()]) :: String.t()
  def longest_common_prefix([head | tail]), do: longest_prefix(tail, head)

  @spec longest_prefix(strs :: [String.t()], prefix :: String.t()) :: String.t()
  defp longest_prefix(_strs, ""), do: ""
  defp longest_prefix([], prefix), do: prefix

  defp longest_prefix([head | tail], prefix) do
    l = common_prefix(prefix, head, 0)
    prefix = String.slice(prefix, 0, l)
    longest_prefix(tail, prefix)
  end

  @spec common_prefix(str1 :: String.t(), str2 :: String.t(), p :: non_neg_integer) ::
          non_neg_integer
  defp common_prefix(<<c::utf8, rest1::binary>>, <<c::utf8, rest2::binary>>, p),
    do: common_prefix(rest1, rest2, p + 1)

  defp common_prefix(_str1, _str2, p), do: p
end
