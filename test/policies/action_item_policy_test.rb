# frozen_string_literal: true

require "test_helper"

class ActionItemPolicyTest < ActiveSupport::TestCase
  setup do
    @organization = Organization.create!(name: "Test Org")
    @admin_user = User.create!(email: "admin@example.com", password: "password")
    @member_user = User.create!(email: "member@example.com", password: "password")
    @assignee_user = User.create!(email: "assignee@example.com", password: "password")
    @other_user = User.create!(email: "other@example.com", password: "password")

    @admin_role = Role.find_or_create_by!(name: "admin")
    @member_role = Role.find_or_create_by!(name: "member")

    UsersRole.create!(user: @admin_user, organization: @organization, role: @admin_role)
    UsersRole.create!(user: @member_user, organization: @organization, role: @member_role)
    UsersRole.create!(user: @assignee_user, organization: @organization, role: @member_role)
    UsersRole.create!(user: @other_user, organization: @organization, role: @member_role)

    @meeting = Meeting.create!(
      title: "Test Meeting",
      organization: @organization,
      user: @member_user,
      start_time: Time.now,
      end_time: Time.now + 1.hour,
      status: "scheduled"
    )

    @action_item = ActionItem.create!(
      meeting: @meeting,
      user: @assignee_user,
      description: "Do something",
      status: "pending"
    )
  end

  test "admin can update action item" do
    policy = Pundit.policy(@admin_user, @action_item)
    assert policy.update?
  end

  test "organizer can update action item" do
    policy = Pundit.policy(@member_user, @action_item)
    assert policy.update?
  end

  test "assignee can update action item" do
    policy = Pundit.policy(@assignee_user, @action_item)
    assert policy.update?
  end

  test "non-assignee non-organizer member cannot update action item" do
    policy = Pundit.policy(@other_user, @action_item)
    assert_not policy.update?
  end
end
