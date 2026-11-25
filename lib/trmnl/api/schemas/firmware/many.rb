# frozen_string_literal: true

require "dry/schema"

module TRMNL
  module API
    module Schemas
      module Firmware
        # Validates API response.
        Many = Dry::Schema.JSON { required(:data).filled(:array).each Record }
      end
    end
  end
end
