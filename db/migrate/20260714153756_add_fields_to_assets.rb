class AddFieldsToAssets < ActiveRecord::Migration[8.1]
  def change
    add_column :assets, :rack, :string
    add_column :assets, :position, :string
    add_column :assets, :slot, :string
    add_column :assets, :notes, :string
    add_column :assets, :json_data, :blob
  end
end
