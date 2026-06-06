class CheckSheetItem < ApplicationRecord
  belongs_to :check_sheet
  has_many :check_sheet_logs, dependent: :destroy

  validates :name, presence: true
end