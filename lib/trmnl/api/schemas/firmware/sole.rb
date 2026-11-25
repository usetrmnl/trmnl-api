# frozen_string_literal: true

require "dry/schema"

module TRMNL
  module API
    module Schemas
      module Firmware
        # Validates API response.
        Sole = Dry::Schema.JSON { required(:data).hash Record }
      end
    end
  end
end
