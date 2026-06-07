class ParetoDistributionBuilder
  attr_reader :categories, :frequencies, :cumulative_percentages

  def initialize(check_sheet_id:)
    @check_sheet_id = check_sheet_id
    @categories = []
    @frequencies = []
    @cumulative_percentages = []
  end

  def build
    data = CheckSheetItem
             .where(check_sheet_id: @check_sheet_id)
             .joins(:check_sheet_logs)
             .group(:name)
             .order('sum_check_sheet_logs_value DESC')
             .sum('check_sheet_logs.value')

    return self if data.empty?

    @categories = data.keys
    @frequencies = data.values.map(&:to_f)

    total = @frequencies.sum
    cumulative = 0.0

    @cumulative_percentages = @frequencies.map do |freq|
      cumulative += freq
      ((cumulative / total) * 100).round(2)
    end

    self
  end
end