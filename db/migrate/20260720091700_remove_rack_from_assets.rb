class RemoveRackFromAssets < ActiveRecord::Migration[8.1]
  def change
    remove_column :assets, :rack, :string
  end
end
