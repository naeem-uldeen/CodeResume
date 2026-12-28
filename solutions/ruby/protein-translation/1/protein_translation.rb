class InvalidCodonError < StandardError; end

module Translation
  
  VALID_CODONS = {
    'AUG' => 'Methionine', 'UUU' => 'Phenylalanine', 'UUC' => 'Phenylalanine',
    'UUA' => 'Leucine',    'UUG' => 'Leucine',       'UCU' => 'Serine',
    'UCC' => 'Serine',     'UCA' => 'Serine',        'UCG' => 'Serine',
    'UAU' => 'Tyrosine',   'UAC' => 'Tyrosine',      'UGU' => 'Cysteine',
    'UGC' => 'Cysteine',   'UGG' => 'Tryptophan',    'UAA' => 'STOP',
    'UAG' => 'STOP',       'UGA' => 'STOP'
  }.freeze

  def self.of_rna(strand)
    strand.scan(/.{1,3}/).each_with_object([]) do |codon, amino_acids|
      raise InvalidCodonError unless VALID_CODONS.key?(codon)
      break amino_acids if VALID_CODONS[codon] == 'STOP'
      amino_acids << VALID_CODONS[codon]
    end
  end
end
