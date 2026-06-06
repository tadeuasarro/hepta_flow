class CheckSheetItemsController < ApplicationController
	before_action :set_check_sheet

	def new
		@check_sheet_item = CheckSheetItem.new(check_sheet: @check_sheet)
	end

  def create
    @check_sheet_item = @check_sheet.check_sheet_items.new(item_params)

    if @check_sheet_item.save
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to @check_sheet, notice: 'Item was successfully added.' }
      end
    else
      respond_to do |format|
        format.turbo_stream { render :new, status: :unprocessable_entity }
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

	private

  def set_check_sheet
    @check_sheet = CheckSheet.find(params[:check_sheet_id])
  end

  def item_params
    params.require(:check_sheet_item).permit(:name)
  end
end