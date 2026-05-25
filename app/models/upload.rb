class Upload < ApplicationRecord
  has_one_attached :pdf

  has_one :study_note, dependent: :destroy

  enum :status, {
    pending: "pending",
    processing: "processing",
    completed: "completed",
    failed: "failed"
  }

  validates :pdf, presence: true
end
