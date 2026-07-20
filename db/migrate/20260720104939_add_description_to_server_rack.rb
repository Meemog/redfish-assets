class AddDescriptionToServerRack < ActiveRecord::Migration[8.1]
  def change
    add_column :server_racks, :description, :string
  end
end
