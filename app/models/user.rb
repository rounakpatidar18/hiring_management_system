class User < ApplicationRecord
  # Devise modules
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  # Enum for roles
  enum :role, { admin: 0, recruiter: 1, candidate: 2 }

  # Associations
  has_many :job_applications, dependent: :destroy
  has_many :jobs, foreign_key: :recruiter_id

  # Set default role for new users
  after_initialize :set_default_role, if: :new_record?

  private

  def set_default_role
    self.role ||= :candidate
  end
end
