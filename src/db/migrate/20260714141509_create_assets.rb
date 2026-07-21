class CreateAssets < ActiveRecord::Migration[8.1]
  def change
    create_table :assets do |t|
      t.string :text_id
      t.string :name

      t.timestamps
    end
  end
end
