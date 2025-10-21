class CreateGoals < ActiveRecord::Migration[7.1]
  def change
    create_table :goals do |t|
      t.string :name
      t.text :description
      t.boolean :achieved?, null: false, default: true
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
