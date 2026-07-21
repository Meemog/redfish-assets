# app/controllers/api/server_racks_controller.rb
class Api::ServerRacksController < Api::BaseController
  before_action :set_rack, only: %i[show update destroy]

  def index
    render json: ServerRack.includes(:assets), include: :assets
  end

  def show
    render json: @rack, include: :assets
  end

  def create
    rack = ServerRack.new(rack_params)

    if rack.save
      render json: rack, status: :created
    else
      render json: { errors: rack.errors.full_messages },
             status: :unprocessable_entity
    end
  end

  def update
    if @rack.update(rack_params)
      render json: @rack
    else
      render json: { errors: @rack.errors.full_messages },
             status: :unprocessable_entity
    end
  end

  def destroy
    @rack.destroy
    head :no_content
  end

  private

  def set_rack
    @rack = ServerRack.includes(:assets).find(params[:id])
  end

  def rack_params
    params.permit(
      :name,
      :description,
      :size
    )
  end
end
