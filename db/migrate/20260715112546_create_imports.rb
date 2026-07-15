class CreateImports < ActiveRecord::Migration[8.1]
  def change
    create_table :imports do |t|
      t.text :json_data
      t.references :asset, null: false, foreign_key: true

      t.timestamps
    end
  end
end
