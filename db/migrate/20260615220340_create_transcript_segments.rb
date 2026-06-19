class CreateTranscriptSegments < ActiveRecord::Migration[8.0]
  def change
    create_table :transcript_segments do |t|
      t.references :meeting, null: false, foreign_key: true
      t.string :speaker, null: false
      t.text :text, null: false
      t.integer :timestamp, null: false
      t.boolean :is_corrected, default: false, null: false
      t.text :original_text

      t.timestamps
    end
  end
end
