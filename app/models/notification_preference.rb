# frozen_string_literal: true

class NotificationPreference < ApplicationRecord
  # associations
  belongs_to :user
  belongs_to :organization

  # rhino
  rhino_owner :organization
  rhino_references [ :organization, :user ]

  # validations
  validates :user, presence: true
  validates :organization, presence: true

  # instance methods
  def display_name
    "#{user&.display_name || 'User'} Preferences"
  end
end
