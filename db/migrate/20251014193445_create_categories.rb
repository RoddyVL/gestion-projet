class CreateCategories < ActiveRecord::Migration[7.1]
  def change
    create_table :categories do |t|
      t.string :name
      t.integer :priority
      t.integer :status, null: false, default: 0
      t.references :goal, null: false, foreign_key: true

      t.timestamps
    end
  end
end
