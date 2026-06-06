class CreateCheckSheets < ActiveRecord::Migration[8.1]
  def change
    create_table :check_sheets do |t|
      t.string :title
      t.text :description
      t.uuid :project_id

      t.timestamps
    end
  end
end
