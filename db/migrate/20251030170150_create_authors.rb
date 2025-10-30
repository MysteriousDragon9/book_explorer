class CreateAuthors < ActiveRecord::Migration[7.2]
  def change
    create_table :authors do |t|
      t.string :name
      t.string :open_library_id
      t.string :birth_date
      t.text :bio

      t.timestamps
    end
    add_index :authors, :open_library_id
  end
end
