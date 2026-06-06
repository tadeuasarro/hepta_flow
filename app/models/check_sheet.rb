class CheckSheet < ApplicationRecord
  has_many :check_sheet_items, dependent: :destroy
  has_many :check_sheet_logs, through: :check_sheet_items

  validates :title, presence: true
end
