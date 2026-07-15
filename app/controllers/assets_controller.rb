class AssetsController < ApplicationController
  def index
    @assets = Asset.all
  end

  def show
    @asset = Asset.find(params[:id])
  end

  def new
  end

  def create
    name = params[:name]
    rack = params[:rack]
    position = params[:position]
    slot = params[:slot]
    notes = params[:notes]
    uploaded_file = params[:file]

    data = JSON.parse(uploaded_file.read)

    asset = Asset.new
    asset.name = name
    asset.rack = rack
    asset.position = position
    asset.slot = slot
    asset.notes = notes
    asset.json_data = uploaded_file
    asset.save
  end
end
