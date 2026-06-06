class CheckSheetLog < ApplicationRecord
  belongs_to :check_sheet_item

  before_validation :set_defaults

  private

  def set_defaults
    self.value ||= 1.0
    self.timestamp ||= Time.current
  end
end