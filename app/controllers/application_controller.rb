class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Devise helper: ensure user is logged in
  before_action :authenticate_user!

  private

  def authenticate_admin!
    unless current_user&.admin?
      flash[:alert] = "You are not authorized to access this page."
      redirect_to root_path
    end
  end

  def authenticate_recruiter!
    unless current_user&.recruiter?
      flash[:alert] = "You are not authorized to access this page."
      redirect_to root_path
    end
  end

  def authenticate_candidate!
    unless current_user&.candidate?
      flash[:alert] = "You are not authorized to access this page."
      redirect_to root_path
    end
  end
end
