# frozen_string_literal: true

require "dry/schema"

module TRMNL
  module API
    module Schemas
      module Firmware
        # Validates record.
        Record = Dry::Schema.JSON do
          required(:label).filled :string
          required(:model).filled :string
          required(:chip_family).filled :string
          required(:latest).filled :string
          required(:url).filled :string
          required(:versions).filled(:array).each(:hash) do
            required(:version).filled :string
            required(:url).filled :string
          end
        end
      end
    end
  end
end
