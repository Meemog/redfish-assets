class Api::AssetsController < Api::BaseController
  before_action :set_asset, only: %i[update destroy]

  def index
    render json: Asset.includes(:imports), include: :imports
  end

  def show
    @asset = Asset.includes(:imports).find(params[:id])
    render json: @asset, include: :imports
  end

  def create
    uploaded_file = params[:file]

    rack = ServerRack.find(params[:server_rack])

    asset = rack.assets.create(asset_params.except(:file))

    if uploaded_file and asset.save
        asset.imports.create(json_data: uploaded_file.read)
        asset.reload
        render json: asset, status: :created
    else
      render json: { errors: asset.errors.full_messages },
             status: :unprocessable_entity
    end
  end

  def update
    @asset.assign_attributes(asset_params.except(:file))

    rack = ServerRack.find(params[:server_rack])

    @asset.server_rack = rack

    if asset_params[:file]
      @asset.imports.create(json_data: asset_params[:file].read)
    end

    if @asset.save
      render json: asset, status: :created
    else
      render json: { errors: asset.errors.full_messages },
             status: :unprocessable_entity
    end
  end

  def destroy
    @asset.destroy
    head :no_content
  end

  private

    def set_asset
      @asset = Asset.find(params[:id])
    end

    def asset_params
      params.permit(
        :id,
        :name,
        :rack,
        :position,
        :slot,
        :notes,
        :file
      )
    end
end
