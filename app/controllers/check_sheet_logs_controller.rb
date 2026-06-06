class CheckSheetLogsController < ApplicationController
  def create
    @check_sheet_item = CheckSheetItem.find(params[:check_sheet_item_id])
    @log = @check_sheet_item.check_sheet_logs.new(value: 1, timestamp: Time.current)

    if @log.save
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to @check_sheet_item.check_sheet, notice: 'Logged successfully.' }
      end
    else
      respond_to do |format|
        format.html { redirect_to @check_sheet_item.check_sheet, alert: 'Failed to log.' }
      end
    end
  end
end