class CreateSteps < ActiveRecord::Migration[7.1]
  def change
    create_table :steps do |t|
      t.string :name
      t.text :description
      t.time :duration
      t.boolean :completed, default: false
      t.integer :priority
      t.references :category, null: false, foreign_key: true

      t.timestamps
    end
  end
end
