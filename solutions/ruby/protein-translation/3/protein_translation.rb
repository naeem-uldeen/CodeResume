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
    strand.scan(/.{1,3}/)
          .take_while { |codon| CODONS[codon] != 'STOP' }
          .map { |codon| CODONS.fetch(codon) { raise InvalidCodonError } }
  end
end
