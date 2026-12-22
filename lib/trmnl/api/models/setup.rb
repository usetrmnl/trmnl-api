# frozen_string_literal: true

module TRMNL
  module API
    module Models
      # Models the data of the API response.
      Setup = ::Data.define :api_key, :friendly_id, :image_url, :is_paired, :message do
        def self.for(attributes) = new(**attributes)

        def initialize(**)
          super(**members.to_h { [it, nil] }, is_paired: false, **)
        end
      end
    end
  end
end
