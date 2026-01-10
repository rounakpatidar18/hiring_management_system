class Admin::DashboardController < ApplicationController
  before_action :authenticate_admin!

  def index
    # Totals
    @total_users        = User.count
    @total_jobs         = Job.count
    @total_applications = JobApplication.count

    # Analytics
    @users_by_role          = User.group(:role).count
    @applications_by_status = JobApplication.group(:status).count
    @jobs_by_day            = Job.group("DATE(created_at)").count
  end
end
