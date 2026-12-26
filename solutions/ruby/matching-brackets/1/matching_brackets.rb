module Brackets

  CLOSERS = '}])'
  private_constant :CLOSERS

  def self.opposite(bracket)
    case bracket
    when '{' then '}'
    when '[' then ']'
    when '(' then ')'
    else false
    end
  end
  private_class_method :opposite

  def self.paired?(brackets)
    expected = []

    brackets.each_char do |bracket|
      closer = opposite(bracket)

      if closer
        expected.push(closer)
      elsif CLOSERS.include?(bracket)
        return false unless expected.pop == bracket
      end
    end

    expected.empty?
  end

end
