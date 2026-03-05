# frozen_string_literal: true

require "minitest/autorun"
require_relative "sort"

class SortTest < Minitest::Test
  def test_standard_package
    assert_equal "STANDARD", sort(10, 10, 10, 1)
  end

  def test_bulky_by_volume_at_threshold
    assert_equal "SPECIAL", sort(100, 100, 100, 1)
  end

  def test_bulky_by_dimension_at_threshold
    assert_equal "SPECIAL", sort(150, 10, 10, 1)
  end

  def test_heavy_at_threshold
    assert_equal "SPECIAL", sort(10, 10, 10, 20)
  end

  def test_rejected_when_bulky_and_heavy
    assert_equal "REJECTED", sort(150, 10, 10, 20)
  end

  def test_boundary_just_below_thresholds
    assert_equal "STANDARD", sort(149, 10, 10, 19.99)
  end
end
