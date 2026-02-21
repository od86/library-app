class CreateMangas < ActiveRecord::Migration[8.1]
  def change
    create_table :mangas do |t|
      t.string :name
      t.string :author
      t.integer :chapters
      t.boolean :finished
      t.boolean :withdrawn

      t.timestamps
    end
  end
end
