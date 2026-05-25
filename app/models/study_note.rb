class StudyNote < ApplicationRecord
  after_initialize :set_defaults
  belongs_to :upload
  STATUSES = %w[uploading processing completed failed].freeze

  validates :status, inclusion: { in: STATUSES }


  def set_defaults
    self.is_favorite = false if is_favorite.nil?
    self.bullet_points ||= []
    self.key_concepts ||= []
    self.quiz_questions ||= []
    self.topics ||= []
    self.ai_quality_score ||= 0
    self.status ||= "uploading"
  end
end
