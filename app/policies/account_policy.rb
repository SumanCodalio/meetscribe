# frozen_string_literal: true

class AccountPolicy < Rhino::AccountPolicy
  def show?
    authorize_action(auth_owner.present?)
  end

  def update?
    authorize_action(auth_owner.present?)
  end
end
