class CreateCheckSheetItems < ActiveRecord::Migration[8.1]
  def change
    create_table :check_sheet_items do |t|
      t.references :check_sheet, null: false, foreign_key: true
      t.string :name

      t.timestamps
    end
  end
end
