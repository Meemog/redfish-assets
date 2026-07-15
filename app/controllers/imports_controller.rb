class ImportsController < ApplicationController
  def show
    @asset = Asset.find(params[:item_id])
    @index = params[:id].to_i - 1
    import = Import.where(asset_id: @asset.id).newest_first.offset(@index).first
    @data = import.format
  end
end
