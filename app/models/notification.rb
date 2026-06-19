# frozen_string_literal: true

class Notification < ApplicationRecord
  self.table_name = "user_notifications"

  # associations
  belongs_to :user
  belongs_to :organization

  # rhino
  rhino_owner :organization
  rhino_references [ :organization, :user ]

  # validations
  validates :title, presence: true
  validates :message, presence: true
  validates :user, presence: true
  validates :organization, presence: true

  # instance methods
  def display_name
    title
  end
end
