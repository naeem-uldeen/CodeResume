class StrandLengthError < ArgumentError
  def initialize(message = 'Strand lengths must be equal')
    super
  end
end

class Hamming
  
  def self.compute(strand1, strand2)
    validate_lengths!(strand1, strand2)
    strand1.chars.zip(strand2.chars).count { |n1, n2| n1 != n2 }
  end

  def self.validate_lengths!(strand1, strand2)
    raise StrandLengthError unless strand1.size == strand2.size
  end
  private_class_method :validate_lengths!
  
end
