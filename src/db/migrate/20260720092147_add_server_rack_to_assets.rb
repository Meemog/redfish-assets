class AddServerRackToAssets < ActiveRecord::Migration[8.1]
  def change
    add_reference :assets, :server_rack, null: false, foreign_key: true
  end
end
