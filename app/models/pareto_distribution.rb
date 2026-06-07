class ParetoDistribution
  include ActiveModel::Model
  include ActiveModel::Attributes # Optional: Enables data types

  attribute :categories, :string
  attribute :frequencies, :string
  attribute :cumulative_percentages, :string

  validates :categories, :frequencies, :cumulative_percentages, presence: true
end