class UploadsController < ApplicationController
  before_action :set_upload, only: [:show]

  def new
    @upload = Upload.new
  end

  def create
    @upload = Upload.new(upload_params)
    @upload.status = "pending"

    if @upload.save
      ProcessUploadJob.perform_later(@upload.id)
      redirect_to @upload
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show; end

  private

  def set_upload
    @upload = Upload.find_by(id: params[:id])
    redirect_to uploads_path, alert: "Upload not found" unless @upload
  end

  def upload_params
    params.require(:upload).permit(:title, :folder, :pdf)
  end
end