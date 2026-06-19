# frozen_string_literal: true

class MemberTranscriptPolicy < MemberPolicy
  def update?
    authorize_action(record.meeting&.user_id == auth_owner&.id)
  end
end
