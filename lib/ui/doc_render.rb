# frozen_string_literal: true

require 'fileutils'

module UI
  # DocRender - Renders documentation for EasyBroker properties
  class DocRender
    OUTPUT_DIR = File.expand_path('../../../output', __dir__)
    OUTPUT_FILE = File.join(OUTPUT_DIR, 'properties.md')
    COLUMNS = %i[
      id
      title
      price
      location
      type
      property_type
      title_image_full
      title_image_thumb
      bedrooms
      bathrooms
      parking_spaces
      lot_size
      construction_size
      updated_at
      agent
      show_prices
      share_commission
    ].freeze

    # properties: Array<EasyBroker::Property> - Array of Property instances
    # Initializes the DocRender with the given properties
    # Returns a DocRender instance
    def initialize(properties)
      @properties = properties
    end

    # Generates the documentation file
    def generate
      FileUtils.mkdir_p(OUTPUT_DIR)

      File.open(OUTPUT_FILE, 'w') do |file|
        file.puts "# EasyBroker Properties Report"
        file.puts

        write_table!(file)
        write_raw_samples(file)
      end

      puts "Documentation generated at #{OUTPUT_FILE}"
    end

    private

    # file: File - Output file handle
    # Writes the properties table in markdown format
    def write_table!(file)
      file.puts "## Properties Table"
      file.puts
      headers = COLUMNS.map { |column| column.to_s.capitalize }
      separator = COLUMNS.map { "---" }

      file.puts "| #{headers.join(' | ')} |"
      file.puts "| #{separator.join(' | ')} |"

      @properties.each do |prop|
        file.puts "| #{scape_markdown(prop.id)} | #{scape_markdown(prop.title)} | #{scape_markdown(prop.price)} | #{scape_markdown(prop.location)} | #{scape_markdown(prop.type)} | #{scape_markdown(prop.property_type)} |"
      end

      file.puts
    end

    # file: File - Output file handle
    # Writes raw samples of the first 3 properties
    def write_raw_samples(f)
      f.puts "## Raw sample (first 3)"
      @properties.first(3).each do |p|
        f.puts "```#{p.raw}"
      end
    end
    
    # text: String - Text to escape
    # Escapes markdown special characters in the text
    # Returns escaped text
    def scape_markdown(text)
      text.to_s.gsub('|', '\|')
    end
  end
end
