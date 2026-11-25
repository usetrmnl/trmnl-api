# frozen_string_literal: true

require "spec_helper"

RSpec.describe TRMNL::API::Endpoints::Firmware do
  subject(:endpoint) { described_class.new requester: }

  include_context "with application dependencies"

  let(:requester) { TRMNL::API::Requester.new http: }

  describe "#call" do
    context "with success (without model)" do
      before do
        response = HTTP::Response.new headers: {content_type: "application/json"},
                                      body: {
                                        data: [
                                          {
                                            label: "TRMNL X",
                                            model: "v2",
                                            chip_family: "ESP32-S3",
                                            latest: "1.2.3",
                                            url: "https://fw.trmnl.com/v2/FW1.2.3.bin",
                                            versions: [
                                              {
                                                version: "1.2.3",
                                                url: "https://fw.trmnl.com/v2/FW1.2.3.bin"
                                              }
                                            ]
                                          }
                                        ]
                                      }.to_json,
                                      status: 200,
                                      version: 1.0

        allow(http).to receive(:get).and_return response
      end

      it "answers success with no arguments" do
        result = endpoint.call

        expect(result).to be_success(
          [
            TRMNL::API::Models::Firmware[
              label: "TRMNL X",
              model_name: "v2",
              chip_family: "ESP32-S3",
              version: "1.2.3",
              uri: "https://fw.trmnl.com/v2/FW1.2.3.bin",
              versions: [
                TRMNL::API::Models::Version[
                  label: "1.2.3",
                  uri: "https://fw.trmnl.com/v2/FW1.2.3.bin"
                ]
              ]
            ]
          ]
        )
      end
    end

    context "with success (with model)" do
      before do
        response = HTTP::Response.new headers: {content_type: "application/json"},
                                      body: {
                                        data: {
                                          label: "TRMNL X",
                                          model: "v2",
                                          chip_family: "ESP32-S3",
                                          latest: "1.2.3",
                                          url: "https://fw.trmnl.com/v2/FW1.2.3.bin",
                                          versions: [
                                            {
                                              version: "1.2.3",
                                              url: "https://fw.trmnl.com/v2/FW1.2.3.bin"
                                            }
                                          ]
                                        }
                                      }.to_json,
                                      status: 200,
                                      version: 1.0

        allow(http).to receive(:get).and_return response
      end

      it "answers success with no arguments" do
        result = endpoint.call "v2"

        expect(result).to be_success(
          TRMNL::API::Models::Firmware[
            label: "TRMNL X",
            model_name: "v2",
            chip_family: "ESP32-S3",
            version: "1.2.3",
            uri: "https://fw.trmnl.com/v2/FW1.2.3.bin",
            versions: [
              TRMNL::API::Models::Version[
                label: "1.2.3",
                uri: "https://fw.trmnl.com/v2/FW1.2.3.bin"
              ]
            ]
          ]
        )
      end
    end

    context "with failure" do
      before do
        response = HTTP::Response.new headers: {content_type: "application/json"},
                                      body: {error: "Danger!"}.to_json,
                                      status: 404,
                                      version: 1.0

        allow(http).to receive(:get).and_return response
      end

      it "answers failure" do
        expect(endpoint.call).to match(Failure(be_a(HTTP::Response)))
      end
    end
  end

  describe "#inspect" do
    it "has inspected attributes" do
      expect(described_class.new.inspect).to match_inspection(
        many_schema: "Dry::Schema::JSON",
        sole_schema: "Dry::Schema::JSON"
      )
    end
  end
end
