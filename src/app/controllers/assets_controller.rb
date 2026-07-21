class AssetsController < ApplicationController
  before_action :set_asset, only: %i[show update edit destroy]
  def index
    @data = {
      "id" => { icon: "-", order: "asc" },
      "name" => { icon: "-", order: "asc" },
      "created_at" => { icon: "-", order: "asc" },
      "server_rack_id" => { icon: "-", order: "asc" },
      "position" => { icon: "-", order: "asc" },
      "slot" => { icon: "-", order: "asc" }
    }

    if %w[id name created_at server_rack_id position slot].include? sort_params[:sort]
      sort_by = sort_params[:sort]
      if sort_params[:order] == "asc"
        direction = "ASC"
        @data[sort_by] = { icon: "↓", order: "desc" }
      else
        direction = "DESC"
        @data[sort_by] = { icon: "↑", order: "asc" }
      end
    end

    if sort_by
      @assets = Asset.order("#{sort_params[:sort]} #{direction}")
    else
      @assets = Asset.all
    end
  end

  def show
    redirect_to item_import_path(@asset, 1)
  end

  def new
    @racks = ServerRack.all
  end

  def create
    uploaded_file = params[:file]

    rack = ServerRack.find(params[:server_rack])

    asset = rack.assets.create(asset_params.except(:file))

    if uploaded_file and asset.save
        asset.imports.create(json_data: uploaded_file.read)
        redirect_to item_import_path(asset, 1)
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @racks = ServerRack.all
  end

  def update
    @asset.assign_attributes(asset_params.except(:file))

    rack = ServerRack.find(params[:server_rack])

    @asset.server_rack = rack

    if asset_params[:file]
      @asset.imports.create(json_data: asset_params[:file].read)
    end

    if @asset.save
      redirect_to item_import_path(@asset, 1)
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
        :id,
        :name,
        :rack,
        :position,
        :slot,
        :notes,
        :file
      )
    end

    def sort_params
      params.permit(
        :sort,
        :order
      )
    end
end
