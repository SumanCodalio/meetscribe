# frozen_string_literal: true

class MemberCalendarIntegrationPolicy < MemberPolicy
  def update?
    authorize_action(record.user_id == auth_owner&.id)
  end

  class Scope < Scope
    def resolve
      super.where(user: auth_owner)
    end
  end
end
