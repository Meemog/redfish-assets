class AssetsController < ApplicationController
  before_action :set_asset, only: %i[show update edit destroy]
  def index
    @assets = Asset.all
  end

  def show
    data = JSON.parse(@asset.json_data)
    @processor = data["ProcessorSummary"]["CoreCount"]
  end

  def new
  end

  def create
    uploaded_file = params[:file]

    asset = Asset.new(asset_params.except(:file))
    asset.json_data = uploaded_file.read
    if asset.save
      redirect_to item_path(asset)
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    @asset.assign_attributes(asset_params.except(:file))
    @asset.json_data = asset_params[:file].read
    if @asset.save
      redirect_to item_path(@asset)
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @asset.destroy
    redirect_to items_path
  end

  private
    def set_asset
      @asset = Asset.find(params[:id])
    end

    def asset_params
      params.permit(
        :name,
        :rack,
        :position,
        :slot,
        :notes,
        :file
      )
    end
end
