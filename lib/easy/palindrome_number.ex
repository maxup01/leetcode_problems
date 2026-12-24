# 9. problem

defmodule PalindromeNumber do
  @spec is_palindrome(x :: integer) :: boolean
  def is_palindrome(x) when x < 0, do: false

  def is_palindrome(x) do
    l = floor(:math.log10(x)) + 1
    digits_equal(x, l)
  end

  @spec digits_equal(x :: non_neg_integer, l :: non_neg_integer) :: boolean
  defp digits_equal(_x, l) when l <= 1, do: true

  defp digits_equal(x, l) do
    p = 10 ** (l - 1)
    fd = div(x, p)
    ld = rem(x, 10)

    if fd != ld do
      false
    else
      digits_equal(div(rem(x, p), 10), l - 2)
    end
  end
end
