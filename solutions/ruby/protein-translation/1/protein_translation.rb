class InvalidCodonError < StandardError; end

module Translation
  CODONS = {
    'AUG' => 'Methionine',
    'UUU' => 'Phenylalanine', 'UUC' => 'Phenylalanine',
    'UUA' => 'Leucine', 'UUG' => 'Leucine',
    'UCU' => 'Serine', 'UCC' => 'Serine', 'UCA' => 'Serine', 'UCG' => 'Serine',
    'UAU' => 'Tyrosine', 'UAC' => 'Tyrosine',
    'UGU' => 'Cysteine', 'UGC' => 'Cysteine',
    'UGG' => 'Tryptophan',
    'UAA' => 'STOP', 'UAG' => 'STOP', 'UGA' => 'STOP'
  }.freeze

  def self.of_rna(strand)
    amino_acids = []

    strand.chars.each_slice(3) do |nucleotides|
      amino_acid = CODONS.fetch(nucleotides.join) { raise InvalidCodonError }
      break if amino_acid == 'STOP'

      amino_acids << amino_acid
    end

    amino_acids
  end
end
