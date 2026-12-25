class BirdCount

  def self.last_week = [0, 2, 5, 3, 7, 8, 4]

  attr_reader :birds_per_day

  def initialize birds_per_day
    @birds_per_day = birds_per_day.dup.freeze
  end

  def yesterday = birds_per_day[-2]

  def total = birds_per_day.sum

  def busy_days = birds_per_day.count { |birds| birds >= 5 }

  def day_without_birds? = birds_per_day.any?(&:zero?)

end
