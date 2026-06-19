# frozen_string_literal: true

require "test_helper"

class TranscriptSegmentPolicyTest < ActiveSupport::TestCase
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

    @segment = TranscriptSegment.create!(
      meeting: @meeting,
      speaker: "Speaker 1",
      text: "Hello world",
      timestamp: "00:01"
    )
  end

  test "admin can update transcript segment" do
    policy = Pundit.policy(@admin_user, @segment)
    assert policy.update?
  end

  test "organizer can update transcript segment" do
    policy = Pundit.policy(@member_user, @segment)
    assert policy.update?
  end

  test "non-organizer member cannot update transcript segment" do
    policy = Pundit.policy(@other_user, @segment)
    assert_not policy.update?
  end
end
