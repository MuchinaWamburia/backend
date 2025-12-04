class BabyLogsController < ApplicationController
  before_action :set_baby_log, only: [:show,:update, :destroy]

  def index
    render json: BabyLog.all
  end
    def show
    render json: @baby_log
    end

  def create
    log = BabyLog.new(baby_log_params)
    if log.save
      render json: log, status: :created
    else
      render json: { errors: log.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    if @baby_log.update(baby_log_params)
      render json: @baby_log
    else
      render json: { errors: @baby_log.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    @baby_log.destroy
    head :no_content
  end

  private

  def set_baby_log
    @baby_log = BabyLog.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    render json: { error: "Baby log not found" }, status: :not_found
  end

  def baby_log_params
    params.require(:baby_log).permit(:log_type, :time, :notes)
  end
end
