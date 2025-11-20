# frozen_string_literal: true

class Follow < ApplicationRecord
  belongs_to :follower, class_name: "User"
  belongs_to :followed, class_name: "User"
  belongs_to :organization

  validates :follower_id, uniqueness: { scope: :followed_id }
  validate :not_following_self

  rhino_owner :organization
  rhino_references [ :follower, :followed, :organization ]

  private

    def not_following_self
      if follower_id == followed_id
        errors.add(:base, "You cannot follow yourself.")
      end
    end
end
