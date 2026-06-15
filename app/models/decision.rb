# frozen_string_literal: true

class Decision < ApplicationRecord
  belongs_to :meeting

  validates :description, presence: true

  rhino_owner :meeting
  rhino_references [ :meeting ]
end
