# frozen_string_literal: true

require 'set'

class InvalidCodonError < StandardError; end

# Translates RNA codons into amino acids.
module Translation
  PROTEIN_CODONS = {
    'Methionine' => %w[AUG],
    'Phenylalanine' => %w[UUU UUC],
    'Leucine' => %w[UUA UUG],
    'Serine' => %w[UCU UCC UCA UCG],
    'Tyrosine' => %w[UAU UAC],
    'Cysteine' => %w[UGU UGC],
    'Tryptophan' => %w[UGG]
  }.freeze

  STOP_CODONS = Set['UAA', 'UAG', 'UGA'].freeze

  CODONS = PROTEIN_CODONS.flat_map do |protein, codons|
    codons.map { |codon| [codon, protein] }
  end.to_h.freeze

  private_constant :PROTEIN_CODONS, :STOP_CODONS, :CODONS

  def self.of_rna(strand)
    strand
      .chars
      .each_slice(3)
      .map(&:join)
      .take_while { |codon| !STOP_CODONS.include?(codon) }
      .map { |codon| CODONS.fetch(codon) { raise InvalidCodonError } }
  end
end
