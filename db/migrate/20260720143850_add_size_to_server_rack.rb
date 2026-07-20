class AddSizeToServerRack < ActiveRecord::Migration[8.1]
  def change
    add_column :server_racks, :size, :integer
  end
end
