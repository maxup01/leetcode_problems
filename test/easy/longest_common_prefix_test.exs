defmodule LongestCommonPrefixTest do
  use ExUnit.Case

  describe "longest_common_prefix/1" do
    test "returns the shared prefix of all strings" do
      assert LongestCommonPrefix.longest_common_prefix(["flower", "flow", "flight"]) == "fl"
    end

    test "returns an empty string when there is no common prefix" do
      assert LongestCommonPrefix.longest_common_prefix(["dog", "racecar", "car"]) == ""
    end
  end
end
