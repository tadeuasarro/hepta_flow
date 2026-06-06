class CheckSheetsController < ApplicationController
	def index
		@check_sheets = CheckSheet.all
	end
	
	def show
		@check_sheet = CheckSheet.find(params[:id])
		@check_sheet_items = @check_sheet.check_sheet_items.includes(:check_sheet_logs)
	end

	def new
		@check_sheet = CheckSheet.new
	end

	def create
		@check_sheet = CheckSheet.new(check_sheet_params)

		if @check_sheet.save
				redirect_to check_sheet_path(@check_sheet), notice: 'Check Sheet was successfully created.'

		else
			if @check_sheet.check_sheet_items.empty?
				3.times { @check_sheet.check_sheet_items.build }
			end

			render :new, status: :unprocessable_entity
		end
  end

	private 

	def check_sheet_params
		params.require(:check_sheet).permit(:title, :description)
	end
end