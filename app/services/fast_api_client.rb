class FastApiClient
  class Error < StandardError; end

  BASE_URL = ENV.fetch("FAST_API_URL", "http://localhost:8000")

  def self.process(upload)
    new.process(upload)
  end

  def initialize
    @conn = Faraday.new(url: BASE_URL) do |f|
      f.request :multipart
      f.request :url_encoded
      f.options.timeout = 60
      f.options.open_timeout = 5
      f.adapter Faraday.default_adapter
    end
  end

  def process(upload)
    response = @conn.post("/process", payload(upload))

    raise Error, "HTTP #{response.status}: #{response.body}" unless response.success?

    JSON.parse(response.body)
  end

  private

  def payload(upload)
    {
      file: Faraday::UploadIO.new(
        StringIO.new(upload.pdf.download),
        "application/pdf",
        upload.pdf.filename.to_s
      )
    }
  end
end