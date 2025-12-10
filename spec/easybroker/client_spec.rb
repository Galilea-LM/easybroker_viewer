require_relative '../../lib/easybroker/client'
require_relative 'spec_helper'

RSpec.describe EasyBroker::Client do
  let(:api_key) { 'l7u502p8v46ba3ppgvj5y2aad50lb9' }
  let(:client) { EasyBroker::Client.new(api_key: api_key) }

  it 'parses successful GET response' do
    stub_request(:get, "https://api.stagingeb.com/v1/properties")
      .with(
        headers: {
          'X-Authorization' => api_key,
          'Accept' => 'application/json'
        }
      )
      .to_return(status: 200, body: '{"content": [{"public_id": 1, "title": "Property 1"}], "pagination": {"next_page": null}}', headers: {})

    response = client.get('properties')
    expect(response).to be_a(Hash)
    expect(response['content']).to be_an(Array)
    expect(response['content'].first['title']).to eq('Property 1')
  end

  it 'raises error on non-200 response' do
    stub_request(:get, "https://api.stagingeb.com/v1/properties")
      .with(
        headers: {
          'X-Authorization' => api_key,
          'Accept' => 'application/json'
        }
      )
      .to_return(status: 401, body: 'Unauthorized', headers: {})

    expect { client.get('properties') }.to raise_error(RuntimeError, /API request failed with status 401/)
  end
end
