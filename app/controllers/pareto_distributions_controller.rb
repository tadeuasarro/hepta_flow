class ParetoDistributionsController < ApplicationController
	before_action :set_check_sheet

  def index
    builder = ParetoDistributionBuilder.new(check_sheet_id: @check_sheet.id).build

    @pareto_distribution = ParetoDistribution.new(
      categories: builder.categories,
      frequencies: builder.frequencies,
      cumulative_percentages: builder.cumulative_percentages
    )
  end

	private

  def set_check_sheet
    @check_sheet = CheckSheet.find(pareto_distribution_params[:check_sheet_id])
  end

  def pareto_distribution_params
    params.permit(:check_sheet_id)
  end
end