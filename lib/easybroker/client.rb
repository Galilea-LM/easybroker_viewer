# frozen_string_literal: true

require 'faraday'
require 'json'

module EasyBroker
  # EasyBroker API Client
  class Client
    BASE_URL = ENV.fetch('EASYBROKER_API_BASE_URL', 'https://api.stagingeb.com')

    # api_key: String - API key for authentication
    # Initializes the client with the given API key
    # Returns a Client instance
    def initialize(api_key:)
      @api_key = api_key
      @req = Faraday.new(url: BASE_URL) do |faraday|
        faraday.request :url_encoded
        faraday.adapter Faraday.default_adapter
      end
    end

    # path: String - API endpoint path
    # params: Hash - Query parameters
    # Returns parsed JSON response
    def get(path, params = {})
      res = @req.get("/v1/#{path}", params) do |r|
        r.headers['X-Authorization'] = @api_key
        r.headers['Accept'] = 'application/json'
      end

      case res.status
      when 200
        JSON.parse(res.body)
      else
        raise "API request failed with status #{res.status}: #{res.body}"
      end
    end
  end
end
