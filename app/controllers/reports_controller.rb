class ReportsController < ApplicationController
  before_action :authenticate_user!

  def index
    @reports = current_user.document_data
  end

  def show
    @report = current_user.document_data.find(params[:id])
  end
end
