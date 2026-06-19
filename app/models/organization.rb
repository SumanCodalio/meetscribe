# frozen_string_literal: true

class Organization < Rhino::Organization
  has_many :users_roles, dependent: :destroy
  has_many :users, through: :users_roles
  has_many :meetings, dependent: :destroy
  has_many :notifications, dependent: :destroy
  has_many :notification_preferences, dependent: :destroy
  has_many :calendar_integrations, dependent: :destroy

  rhino_references [ { users_roles: [ :role ] } ]
end
