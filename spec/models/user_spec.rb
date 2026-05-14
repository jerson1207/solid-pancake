require 'rails_helper'

RSpec.describe User, type: :model do
  describe "validations" do
    it "is valid with valid attributes" do
      user = User.new(
        email: "test@example.com",
        password: "password123",
        role: :guess
      )

      expect(user).to be_valid
    end
  end

  describe "roles" do
    it "defaults to guess role" do
      user = User.create!(
        email: "default@example.com",
        password: "password123"
      )

      expect(user.guess?).to be true
    end

    it "can be owner" do
      user = User.new(
        email: "owner@example.com",
        password: "password123",
        role: :owner
      )

      expect(user.owner?).to be true
    end

    it "defines the correct enum values" do
      expect(User.roles).to eq(
        "guess" => 0,
        "owner" => 1
      )
    end
  end
end
