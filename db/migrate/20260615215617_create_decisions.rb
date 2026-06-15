class CreateDecisions < ActiveRecord::Migration[7.2]
  def change
    create_table :decisions do |t|
      t.string :description, null: false
      t.references :meeting, null: false, foreign_key: true

      t.timestamps
    end
  end
end
