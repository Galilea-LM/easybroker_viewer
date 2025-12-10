#!/usr/bin/env ruby
require_relative 'lib/easybroker/client'
require_relative 'lib/easybroker/properties_fetcher'
require_relative 'lib/easybroker/property'
require_relative 'lib/ui/table_render'
require_relative 'lib/ui/doc_render'
require 'tty-prompt'

API_KEY = ENV['EASYBROKER_API_KEY'] || 'l7u502p8v46ba3ppgvj5y2aad50lb9'
client = EasyBroker::Client.new(api_key: API_KEY)
fetcher = EasyBroker::PropertiesFetcher.new(client: client)
prompt = TTY::Prompt.new

loop do
  choice = prompt.select( "EasyBroker Viewer - Select an option:", cycle: true) do |menu|
    menu.choice 'List Properties', :show
    menu.choice 'Generate Markdown Report', :report
    menu.choice 'Run tests', :tests
    menu.choice 'Exit', :exit
  end

  case choice
  when :show
    begin
      puts "Fetching properties..."
      props = fetcher.all_properties
      UI::TableRender.new(props).render
    rescue => e
      puts "Error fetching properties: #{e.message}"
    end
  when :report
    begin
      puts "Fetching properties..."
      props = fetcher.all_properties
      path = UI::DocRender.new(props).generate
      puts "Markdown report generated at #{path}"
    rescue => e
      puts "Error generating report: #{e.message}"
    end
  when :tests
    puts "Running tests..."
    system('rspec')
  when :exit
    puts "Bye..."
    exit
  end
end
