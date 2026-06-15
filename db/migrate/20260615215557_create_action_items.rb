class CreateActionItems < ActiveRecord::Migration[7.2]
  def change
    create_table :action_items do |t|
      t.string :description, null: false
      t.datetime :due_date
      t.string :status
      t.references :meeting, null: false, foreign_key: true
      t.references :user, null: true, foreign_key: true

      t.timestamps
    end
  end
end
