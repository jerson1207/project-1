class CreateUploads < ActiveRecord::Migration[8.1]
  def change
    create_table :uploads do |t|
      t.string :title
      t.string :folder
      t.string :status, default: "pending", null: false
      t.text :summary

      t.timestamps
    end
  end
end
