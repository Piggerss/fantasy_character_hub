class CreateCharacters < ActiveRecord::Migration[8.1]
  def change
    create_table :characters do |t|
      t.string :name
      t.string :class_name
      t.integer :level

      t.timestamps
    end
  end
end
