class Admin::DashboardController < ApplicationController
  before_action :authenticate_admin!

  def index
    @users = User.count
    @jobs = Job.count
    @applications = JobApplication.count
  end
end
