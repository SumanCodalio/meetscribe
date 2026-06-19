# frozen_string_literal: true

class MemberActionItemPolicy < MemberPolicy
  def update?
    is_assignee = record.user_id == auth_owner&.id
    is_organizer = record.meeting&.user_id == auth_owner&.id
    authorize_action(is_assignee || is_organizer)
  end
end
