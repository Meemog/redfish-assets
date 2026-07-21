require "rails_helper"

RSpec.describe "API endpoints", type: :request do
  describe "GET /api/assets" do
    it "returns a JSON list of assets" do
      rack = ServerRack.create!(name: "Rack A", description: "Test rack", size: 10)
      Asset.create!(name: "Asset 1", position: "A1", slot: "S1", server_rack: rack)

      get "/api/assets"

      expect(response).to have_http_status(:ok)
      expect(response.content_type).to include("application/json")
      expect(JSON.parse(response.body)).to be_an(Array)
    end
  end

  describe "GET /api/server_racks" do
    it "returns a JSON list of server racks" do
      ServerRack.create!(name: "Rack A", description: "Test rack", size: 10)

      get "/api/server_racks"

      expect(response).to have_http_status(:ok)
      expect(response.content_type).to include("application/json")
      expect(JSON.parse(response.body)).to be_an(Array)
    end
  end

  describe "POST /api/server_racks" do
    it "creates a server rack" do
      post "/api/server_racks", params: { name: "Rack B", description: "New rack", size: 20 }

      expect(response).to have_http_status(:created)
      body = JSON.parse(response.body)
      expect(body["name"]).to eq("Rack B")
      expect(body["size"]).to eq(20)
    end
  end

  describe "POST /api/assets" do
    it "creates an asset with uploaded import JSON" do
      rack = ServerRack.create!(name: "Rack C", description: "Test rack", size: 15)
      json_file = Tempfile.new(["asset", ".json"])
      json_file.write({ data: "payload" }.to_json)
      json_file.rewind

      post "/api/assets", params: { name: "Asset 2", position: "B2", slot: "S2", server_rack: rack.id, file: Rack::Test::UploadedFile.new(json_file.path, "application/json") }

      expect(response).to have_http_status(:created)
      body = JSON.parse(response.body)
      expect(body["name"]).to eq("Asset 2")
      expect(body["id"]).to be_present

      asset = Asset.find(body["id"])
      expect(asset.imports.count).to eq(1)
    ensure
      json_file.close
      json_file.unlink
    end
  end
end
