class CreateServerRacks < ActiveRecord::Migration[8.1]
  def change
    create_table :server_racks do |t|
      t.string :name

      t.timestamps
    end
  end
end
