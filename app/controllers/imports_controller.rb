class ImportsController < ApplicationController
  def show
    @asset = Asset.find(params[:item_id])
    @index = params[:id].to_i - 1
    if @index < 0
      redirect_to item_import_path(@asset, 1) and return
    end

    num_imports = Import.where(asset_id: @asset.id).count
    if @index > num_imports - 1
      redirect_to item_import_path(@asset, num_imports) and return
    end

    @first = false
    if @index == 0
      @first = true
    end
    @last = false
    if @index == num_imports - 1
      @last = true
    end

    import = Import.where(asset_id: @asset.id).newest_first.offset(@index).first
    @data = import.format
    @raw = import.json_data
  end
end
