class ProcessUploadJob < ApplicationJob
  queue_as :processing

  retry_on FastApiClient::Error, wait: :exponentially_longer, attempts: 3

  def perform(upload_id)
    upload = Upload.find(upload_id)

    upload.update!(status: "processing")

    json = FastApiClient.process(upload)

    study_note = StudyNoteBuilder.build(upload, json)
    study_note.save!

    upload.update!(status: "completed")

    study_note

  rescue => e
    Rails.logger.error("[ProcessUploadJob] #{e.class}: #{e.message}")

    upload.update!(status: "failed") if upload
    raise
  end
end