# frozen_string_literal: true

require 'tty-table'
require 'pastel'

module UI
  # TableRender - Renders properties in a table format
  class TableRender
    COLUMNS = %i[
      id
      title
      price
      location
      type
      property_type
      bedrooms
      bathrooms
      parking_spaces
      lot_size
      construction_size
      agent
    ].freeze

    # properties: Array<EasyBroker::Property> - Array of Property instances
    # Initializes the TableRender with the given properties
    # Returns a TableRender instance
    def initialize(properties)
      @properties = properties
      @pastel = Pastel.new
    end

    # Renders the properties in a table format
    def render
      table = TTY::Table.new(headers, rows)

      puts @pastel.decorate("=== Properties (#{@properties.size}) ===", :bold, :green)
      puts table.render(:unicode, multiline: true, padding: [0, 1])
      puts
    end

    private

    # Returns the rows for the table
    def rows
      @properties.map do |prop|
        COLUMNS.map { |method| prop.public_send(method) || "" }
      end
    end

    # Returns the headers for the table
    def headers
      COLUMNS.map { |c| c.to_s.capitalize }
    end
  end
end
