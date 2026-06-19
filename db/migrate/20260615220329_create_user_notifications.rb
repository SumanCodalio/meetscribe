class CreateUserNotifications < ActiveRecord::Migration[8.0]
  def change
    create_table :user_notifications do |t|
      t.references :user, null: false, foreign_key: true
      t.references :organization, null: false, foreign_key: true
      t.string :title, null: false
      t.text :message, null: false
      t.boolean :is_read, default: false, null: false

      t.timestamps
    end
  end
end
