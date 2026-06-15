class CreateTranscripts < ActiveRecord::Migration[7.2]
  def change
    create_table :transcripts do |t|
      t.text :content, null: false
      t.text :original_content
      t.string :speaker_name
      t.datetime :start_timestamp
      t.datetime :end_timestamp
      t.boolean :is_corrected, default: false
      t.references :meeting, null: false, foreign_key: true

      t.timestamps
    end
  end
end
