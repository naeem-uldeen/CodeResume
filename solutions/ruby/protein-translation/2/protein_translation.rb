class InvalidCodonError < StandardError; end

module Translation

  CODONS = {
    'AUG' => 'Methionine', 'UUU' => 'Phenylalanine', 'UUC' => 'Phenylalanine',
    'UUA' => 'Leucine',    'UUG' => 'Leucine',       'UCU' => 'Serine',
    'UCC' => 'Serine',     'UCA' => 'Serine',        'UCG' => 'Serine',
    'UAU' => 'Tyrosine',   'UAC' => 'Tyrosine',      'UGU' => 'Cysteine',
    'UGC' => 'Cysteine',   'UGG' => 'Tryptophan',    'UAA' => 'STOP',
    'UAG' => 'STOP',       'UGA' => 'STOP'
  }.freeze

  def self.of_rna(strand)
    strand.scan(/.{1,3}/).each_with_object([]) do |codon, amino_acids|
      raise InvalidCodonError unless CODONS.key?(codon)
      break amino_acids if CODONS[codon] == 'STOP'
      amino_acids << CODONS[codon]
    end
  end
end
