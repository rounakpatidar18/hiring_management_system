class JobApplication < ApplicationRecord
  enum :status, { applied: 0, shortlisted: 1, rejected: 2 }

  belongs_to :user
  belongs_to :job

  has_one_attached :resume
end
