# frozen_string_literal: true

require "test_helper"

class SummaryPolicyTest < ActiveSupport::TestCase
  setup do
    @organization = Organization.create!(name: "Test Org")
    @admin_user = User.create!(email: "admin@example.com", password: "password")
    @member_user = User.create!(email: "member@example.com", password: "password")
    @other_user = User.create!(email: "other@example.com", password: "password")

    @admin_role = Role.find_or_create_by!(name: "admin")
    @member_role = Role.find_or_create_by!(name: "member")

    UsersRole.create!(user: @admin_user, organization: @organization, role: @admin_role)
    UsersRole.create!(user: @member_user, organization: @organization, role: @member_role)
    UsersRole.create!(user: @other_user, organization: @organization, role: @member_role)

    @meeting = Meeting.create!(
      title: "Test Meeting",
      organization: @organization,
      user: @member_user,
      start_time: Time.now,
      end_time: Time.now + 1.hour,
      status: "scheduled"
    )

    @summary = Summary.create!(
      meeting: @meeting,
      content: "This is a summary"
    )
  end

  test "admin can update summary" do
    policy = Pundit.policy(@admin_user, @summary)
    assert policy.update?
  end

  test "organizer can update summary" do
    policy = Pundit.policy(@member_user, @summary)
    assert policy.update?
  end

  test "non-organizer member cannot update summary" do
    policy = Pundit.policy(@other_user, @summary)
    assert_not policy.update?
  end
end
