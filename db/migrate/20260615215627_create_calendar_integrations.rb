class CreateCalendarIntegrations < ActiveRecord::Migration[7.2]
  def change
    create_table :calendar_integrations do |t|
      t.string :provider, null: false
      t.string :access_token
      t.string :refresh_token
      t.datetime :expires_at
      t.references :organization, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
