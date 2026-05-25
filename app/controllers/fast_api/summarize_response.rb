# app/contracts/fast_api/summarize_response.rb

module FastApi
  class SummarizeResponse
    def initialize(json)
      @json = json.deep_symbolize_keys
    end

    def summary
      @json[:short_summary] || @json[:summary]
    end

    def bullet_points
      @json[:bullet_points] || []
    end

    def topics
      @json[:topics] || []
    end

    def valid?
      summary.present?
    end

    def raw
      @json
    end
  end
end
