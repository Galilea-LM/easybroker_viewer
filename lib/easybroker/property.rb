# frozen_string_literal: true

module EasyBroker
  # EasyBroker Property Model
  class Property
    # Example of attrs:
    #  {
    #     "public_id" => "EB-B5525",
    #     "title" => "Oficinas en Venta Torre Albia en Monterrey",
    #     "title_image_full" => "https://assets.stagingeb.com/property_images/25525/51470/EB-B5525.jpg?version=1555544616",
    #     "title_image_thumb" => "https://assets.stagingeb.com/property_images/25525/51470/EB-B5525.jpg?version=15555446160026width=200",
    #     "location" => "Santa María, Monterrey, Nuevo León",
    #     "operations" => [
    #       {
    #         "type" => "sale",
    #         "amount" => 2370844.0,
    #         "currency" => "MXN",
    #         "formatted_amount" => "$2,370,844",
    #         "commission" => {
    #           "type" => "percentage"
    #         },
    #         "unit" => "total"
    #       }
    #     ],
    #     "bedrooms" => nil,
    #     "bathrooms" => nil,
    #     "parking_spaces" => nil,
    #     "property_type" => "Oficina",
    #     "lot_size" => nil,
    #     "construction_size" => nil,
    #     "updated_at" => "2024-08-12T23:34:12-06:00",
    #     "agent" => "chucho guzmán",
    #     "show_prices" => true,
    #     "share_commission" => false
    #  }
    #

    attr_reader :id, :title, :price, :location, :type, :raw, :property_type, :title_image_full, :title_image_thumb, 
                :bedrooms, :bathrooms, :parking_spaces, :lot_size, :construction_size, :updated_at, :agent, :show_prices, :share_commission

    # attrs: Hash - Property attributes from API response
    # Initializes a Property instance with given attributes
    # Returns a Property instance
    def initialize(attrs = {})
      @id = attrs['public_id']
      @title = attrs['title']
      @price = extract_price(attrs)
      @location = attrs['location']
      @type = extract_type(attrs)
      @property_type = attrs['property_type']
      @title_image_full = attrs['title_image_full']
      @title_image_thumb = attrs['title_image_thumb']
      @bedrooms = attrs['bedrooms']
      @bathrooms = attrs['bathrooms']
      @parking_spaces = attrs['parking_spaces']
      @lot_size = attrs['lot_size']
      @construction_size = attrs['construction_size']
      @updated_at = attrs['updated_at']
      @agent = attrs['agent']
      @show_prices = attrs['show_prices']
      @share_commission = attrs['share_commission']
      @raw = attrs
    end

    # Builds a hash with all public attribute readers defined in this class.
    # It collects methods that don't end with '=' and uses them as keys.
    # Example:
    #   obj.to_h
    #   # => { id: id, title: "title", price: "price", ... }
    def to_h
      self.class
          .instance_methods(false)
          .grep_v(/=$/)
          .index_with { |m| public_send(m) }
    end

    private

    # attrs: Hash - Property attributes from API response
    # Extracts and returns the formatted price
    def extract_price(attrs)
      attrs.dig('operations', 0, 'formatted_amount')
    end

    # attrs: Hash - Property attributes from API response
    # Extracts and returns the property type sales/rent
    def extract_type(attrs)
      attrs.dig('operations', 0, 'type')
    end
  end
end
