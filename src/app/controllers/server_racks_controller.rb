class ServerRacksController < ApplicationController
  before_action :set_rack, only: %i[show update edit destroy]
  def index
    @data = {
      "id" => { icon: "-", order: "asc" },
      "name" => { icon: "-", order: "asc" },
      "created_at" => { icon: "-", order: "asc" },
      "size" => { icon: "-", order: "asc" }
    }

    if %w[id name created_at size].include? sort_params[:sort]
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
      @racks = ServerRack.order("#{sort_params[:sort]} #{direction}")
    else
      @racks = ServerRack.all
    end
  end

  def show
  end

  def new
  end

  def create
    rack = ServerRack.new(rack_params)

    if rack.save
      redirect_to server_rack_path(rack)
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    @rack.assign_attributes(rack_params)

    if @rack.save
      redirect_to server_rack_path(@rack)
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @rack.destroy
    redirect_to server_racks_path
  end

  private
    def sort_params
      params.permit(
        :sort,
        :order
      )
    end

    def set_rack
      @rack = ServerRack.find(params[:id])
    end

    def rack_params
      params.permit(
        :name,
        :description,
        :size
      )
    end
end
