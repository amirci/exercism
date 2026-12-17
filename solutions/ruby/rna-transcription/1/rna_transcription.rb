# frozen_string_literal: true

# Transcribes DNA nucleotide sequences into their RNA complements.
class Complement
  DNA_NUCLEOTIDES = 'GCTA'
  RNA_NUCLEOTIDES = 'CGAU'

  def self.of_dna(sequence)
    sequence.tr(DNA_NUCLEOTIDES, RNA_NUCLEOTIDES)
  end
end
