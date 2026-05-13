class AdminController < ApplicationController
  before_action :authenticate_user!
  before_action :require_owner

  private

  def require_owner
    redirect_to root_path, alert: "Not authorized" unless current_user.owner?
  end
end
