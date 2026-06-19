# frozen_string_literal: true

class MemberMeetingPolicy < MemberPolicy
  def update?
    authorize_action(record.user_id == auth_owner&.id)
  end
end
