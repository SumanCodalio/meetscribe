# frozen_string_literal: true

class Summary < ApplicationRecord
  belongs_to :meeting

  validates :content, presence: true

  rhino_owner :meeting
  rhino_references [ :meeting ]
end
