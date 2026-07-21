class RemoveTextIdFromAssets < ActiveRecord::Migration[8.1]
  def change
    remove_column :assets, :text_id, :string
  end
end
