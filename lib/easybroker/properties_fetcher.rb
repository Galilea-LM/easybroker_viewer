# frozen_string_literal: true

require_relative 'client'
require_relative 'property'
require "pry"


module EasyBroker
  # Fetches properties from EasyBroker API
  class PropertiesFetcher
    # client: EasyBroker::Client - API client instance
    # Initializes the PropertiesFetcher with the given client
    # Returns a PropertiesFetcher instance
    def initialize(client:)
      @client = client
    end

    # params: Hash - Query parameters for fetching properties
    # Fetches all properties handling pagination
    # Returns an array of EasyBroker::Property instances
    def all_properties(params = {})
      page = 1
      per_page = 50
      results = []

      loop do
        response = @client.get('properties', params.merge(page: page, limit: per_page))

        items = parse_contents(response)
        items.each { |item| results << Property.new(item) }

        break unless next_page?(response)

        page += 1
      end

      results
    end

    private

    # response: Hash - API response
    # Parses and returns the content array from the response
    # Returns an array of property attributes
    def parse_contents(response)
      if response.is_a?(Hash) && response.key?('content')
        response['content']
      elsif response.is_a?(Array)
        response
      else
        []
      end
    end

    # response: Hash - API response
    # Determines if there is a next page based on the response pagination
    # Returns true if there is a next page, false otherwise
    def next_page?(response)
      next_page_url = response['pagination']['next_page']
      !next_page_url.to_s.empty?
    end
  end
end
