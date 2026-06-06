class CreateCheckSheetLogs < ActiveRecord::Migration[8.1]
  def change
    create_table :check_sheet_logs do |t|
      t.references :check_sheet_item, null: false, foreign_key: true
      t.decimal :value
      t.datetime :timestamp

      t.timestamps
    end
  end
end
