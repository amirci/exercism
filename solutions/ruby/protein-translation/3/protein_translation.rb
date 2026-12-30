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

  def self.to_protein_or_raise(codon)
    CODONS.fetch(codon) { raise InvalidCodonError }
  end
  private_class_method :to_protein_or_raise

  def self.of_rna(strand)
    strand
      .scan(/.{1,3}/m)
      .take_while { |codon| !STOP_CODONS.include?(codon) }
      .map(&method(:to_protein_or_raise))
  end
end
