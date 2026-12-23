defmodule TwoSumSolutionTest do
  use ExUnit.Case

  describe "two_sum/2" do
    test "returns the indices of the first two numbers adding up to the target" do
      assert TwoSumSolution.two_sum([2, 7, 11, 15], 9) == [0, 1]
    end

    test "finds a pair that does not start at index 0" do
      assert TwoSumSolution.two_sum([3, 2, 4], 6) == [1, 2]
    end

    test "handles duplicate values" do
      assert TwoSumSolution.two_sum([3, 3], 6) == [0, 1]
    end
  end
end
