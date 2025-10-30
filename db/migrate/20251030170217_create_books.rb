class CreateBooks < ActiveRecord::Migration[7.2]
  def change
    create_table :books do |t|
      t.string :title
      t.string :open_library_work_id
      t.text :description
      t.integer :first_publish_year
      t.integer :cover_id
      t.references :author, null: false, foreign_key: true

      t.timestamps
    end
    add_index :books, :open_library_work_id
  end
end
