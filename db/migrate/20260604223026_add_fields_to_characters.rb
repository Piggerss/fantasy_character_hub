class AddFieldsToCharacters < ActiveRecord::Migration[8.1]
  def change
    add_column :characters, :race, :string
    add_column :characters, :hp, :integer
    add_column :characters, :mana, :integer
    add_column :characters, :description, :text
  end
end
