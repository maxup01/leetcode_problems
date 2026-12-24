defmodule PalindromeNumberTest do
  use ExUnit.Case

  describe "is_palindrome/1" do
    test "returns true when the digits read the same both ways" do
      assert PalindromeNumber.is_palindrome(121) == true
    end

    test "returns false for negative numbers" do
      assert PalindromeNumber.is_palindrome(-121) == false
    end

    test "returns false when only the trailing zero would match" do
      assert PalindromeNumber.is_palindrome(10) == false
    end
  end
end
