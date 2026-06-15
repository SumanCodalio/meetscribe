class CreateSummaries < ActiveRecord::Migration[7.2]
  def change
    create_table :summaries do |t|
      t.text :content, null: false
      t.references :meeting, null: false, foreign_key: true

      t.timestamps
    end
  end
end
