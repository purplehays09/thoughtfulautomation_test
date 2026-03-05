def sort(width, height, length, mass)
  return 'REJECTED' if [width, height, length, mass].any? { |value| !value.is_a?(Numeric) }

  bulky_threshold = 1_000_000
  dimension_threshold = 150
  heavy_threshold = 20

  is_bulky = (width * height * length) >= bulky_threshold || [width, height, length].any? { |dimension| dimension >= dimension_threshold }
  is_heavy = mass >= heavy_threshold

  if is_bulky && is_heavy
    'REJECTED'
  elsif is_bulky || is_heavy
    'SPECIAL'
  else
    'STANDARD'
  end
end
