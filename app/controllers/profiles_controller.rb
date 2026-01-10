class ProfilesController < ApplicationController
  before_action :authenticate_user!
  before_action :authenticate_candidate!

  def show
    @user = current_user
    @applications = @user.job_applications.includes(:job)
  end
end
