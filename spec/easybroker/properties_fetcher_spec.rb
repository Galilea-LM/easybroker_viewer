require_relative '../../lib/easybroker/properties_fetcher'
require_relative '../../lib/easybroker/client'
require_relative 'spec_helper'

RSpec.describe EasyBroker::PropertiesFetcher do
  let(:api_key) { 'l7u502p8v46ba3ppgvj5y2aad50lb9' }
  let(:client) { EasyBroker::Client.new(api_key: api_key) }
  let(:fetcher) { EasyBroker::PropertiesFetcher.new(client: client) }

  describe '#all_properties' do
    it 'fetches all properties across multiple pages' do
      stub_request(:get, "https://api.stagingeb.com/v1/properties?page=1&limit=50")
        .with(
          headers: {
            'X-Authorization' => api_key,
            'Accept' => 'application/json'
          }
        )
        .to_return(status: 200, body: '{"content": [{"public_id": 1, "title": "Property 1"}], "pagination": {"next_page": "https://api.stagingeb.com/v1/properties?page=2&limit=50"}}', headers: {})

      stub_request(:get, "https://api.stagingeb.com/v1/properties?page=2&limit=50")
        .with(
          headers: {
            'X-Authorization' => api_key,
            'Accept' => 'application/json'
          }
        )
        .to_return(status: 200, body: '{"content": [{"public_id": 2, "title": "Property 2"}], "pagination": {"next_page": null}}', headers: {})

      properties = fetcher.all_properties
      expect(properties.length).to eq(2)
      expect(properties.first.title).to eq('Property 1')
      expect(properties.last.title).to eq('Property 2')
    end
  end
end
