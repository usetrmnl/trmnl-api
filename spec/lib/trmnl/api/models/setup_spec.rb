# frozen_string_literal: true

require "spec_helper"

RSpec.describe TRMNL::API::Models::Setup do
  subject(:model) { described_class.new }

  describe ".for" do
    it "answers record for attributes" do
      attributes = {
        api_key: "abc",
        friendly_id: "10CBAF",
        image_url: "https://trmnl.com/images/logo.bmp",
        is_paired: false,
        message: "Welcome!"
      }

      expect(described_class.for(attributes)).to eq(described_class[**attributes])
    end
  end

  describe "#initialize" do
    it "answers default attributes" do
      expect(model.to_h).to eq(
        api_key: nil,
        friendly_id: nil,
        image_url: nil,
        is_paired: false,
        message: nil
      )
    end
  end

  describe "#to_json" do
    it "answers JSON" do
      payload = JSON model.to_json, symbolize_names: true

      expect(payload).to eq(
        api_key: nil,
        friendly_id: nil,
        image_url: nil,
        is_paired: false,
        message: nil
      )
    end
  end
end
