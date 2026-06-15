class CreateMeetings < ActiveRecord::Migration[7.2]
  def change
    create_table :meetings do |t|
      t.string :title, null: false
      t.datetime :start_time
      t.datetime :end_time
      t.string :event_identifier
      t.string :status
      t.string :transcription_language
      t.references :organization, null: false, foreign_key: true

      t.timestamps
    end
  end
end
