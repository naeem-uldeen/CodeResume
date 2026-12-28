module Brackets

  PAIRS = { '(' => ')', '[' => ']', '{' => '}' }.freeze
  private_constant :PAIRS

  def self.paired?(brackets)
    expected = []

    brackets.each_char do |bracket|
      closer = PAIRS[bracket]

      if closer
        expected.push(closer)
      elsif PAIRS.value?(bracket)
        return false unless expected.pop == bracket
      end
    end

    expected.empty?
  end

end
