class CreateMeetingParticipants < ActiveRecord::Migration[7.2]
  def change
    create_table :meeting_participants do |t|
      t.string :name
      t.string :email, null: false
      t.string :role
      t.references :meeting, null: false, foreign_key: true
      t.references :user, null: true, foreign_key: true

      t.timestamps
    end
  end
end
