class CreateStudyNotes < ActiveRecord::Migration[8.1]
  def change
    create_table :study_notes do |t|
      t.references :upload, null: false, foreign_key: true

      t.string :title
      t.text :original_text
      t.string :file_url
      t.string :file_type

      t.text :short_summary

      t.jsonb :bullet_points, default: []
      t.jsonb :key_concepts, default: []
      t.jsonb :quiz_questions, default: []
      t.jsonb :topics, default: []

      t.string :folder

      t.boolean :is_favorite, default: false, null: false
      t.string :status, default: "uploading", null: false

      t.integer :ai_quality_score, default: 0

      t.timestamps
    end
  end
end
