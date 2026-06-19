# frozen_string_literal: true

class OrganizationPolicy < Rhino::OrganizationPolicy
  def update?
    # Allow admins of the organization to update it
    is_admin = auth_owner&.users_roles&.exists?(organization: record, role: Role.find_by(name: 'admin'))
    authorize_action(is_admin)
  end
end
