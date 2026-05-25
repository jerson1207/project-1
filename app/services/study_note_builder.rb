class StudyNoteBuilder
  def self.build(upload, ai_response)
    new(upload, ai_response).build
  end

  def initialize(upload, ai_response)
    @upload = upload
    @data = ai_response.deep_symbolize_keys
  end

  def build
    upload.build_study_note(
      title: @data[:title],
      original_text: @data[:original_text],
      file_url: @data[:file_url],
      file_type: @data[:file_type],
      short_summary: @data[:short_summary],
      bullet_points: normalize_array(:bullet_points),
      key_concepts: normalize_array(:key_concepts),
      quiz_questions: normalize_array(:quiz_questions),
      topics: normalize_array(:topics),
      folder: @data[:folder],
      is_favorite: @data.fetch(:is_favorite, false),
      status: @data.fetch(:status, "completed"),
      ai_quality_score: @data.fetch(:ai_quality_score, 0)
    )
  end

  private

  attr_reader :upload

  def normalize_array(key)
    @data[key] || []
  end
end