require_relative '../../lib/easybroker/property'
require_relative 'spec_helper'

RSpec.describe EasyBroker::Property do
  let!(:attributes) do
    {
      "public_id" => "EB-B5525",
      "title" => "Oficinas en Venta Torre Albia en Monterrey",
      "title_image_full" => "https://assets.stagingeb.com/property_images/25525/51470/EB-B5525.jpg?version=1555544616",
      "title_image_thumb" => "https://assets.stagingeb.com/property_images/25525/51470/EB-B5525.jpg?version=15555446160026width=200",
      "location" => "Santa María, Monterrey, Nuevo León",
      "operations" => [
        {
          "type" => "sale",
          "amount" => 2370844.0,
          "currency" => "MXN",
          "formatted_amount" => "$2,370,844",
          "commission" => {
            "type" => "percentage"
          },
          "unit" => "total"
        }
      ],
      "bedrooms" => nil,
      "bathrooms" => nil,
      "parking_spaces" => nil,
      "property_type" => "Oficina",
      "lot_size" => nil,
      "construction_size" => nil,
      "updated_at" => "2024-08-12T23:34:12-06:00",
      "agent" => "chucho guzmán",
      "show_prices" => true,
      "share_commission" => false
    }
  end

  let!(:property) { EasyBroker::Property.new(attributes) }

  it 'initializes with attributes' do
    expect(property.id).to eq('EB-B5525')
    expect(property.title).to eq('Oficinas en Venta Torre Albia en Monterrey')
    expect(property.price).to eq('$2,370,844')
    expect(property.location).to eq('Santa María, Monterrey, Nuevo León')
    expect(property.type).to eq('sale')
    expect(property.property_type).to eq('Oficina')
  end
end
