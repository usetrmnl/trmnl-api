# frozen_string_literal: true

require "inspectable"
require "pipeable"

module TRMNL
  module API
    module Endpoints
      # Handles API request/response.
      class Firmware
        include TRMNL::API::Dependencies[
          :requester,
          many_schema: "schemas.firmware.many",
          sole_schema: "schemas.firmware.sole",
          model: "models.firmware"
        ]

        include Inspectable[many_schema: :type, sole_schema: :type]
        include Pipeable

        def call(model_name = nil) = model_name ? sole(model_name) : many

        private

        def sole model_name
          pipe(
            requester.get("firmware/#{model_name}"),
            try(:parse, catch: JSON::ParserError),
            validate(sole_schema, as: :to_h),
            as(:fetch, :data),
            to(model, :for)
          )
        end

        def many
          pipe(
            requester.get("firmware"),
            try(:parse, catch: JSON::ParserError),
            validate(many_schema, as: :to_h),
            as(:fetch, :data),
            map { |data| model.for(**data) }
          )
        end
      end
    end
  end
end
