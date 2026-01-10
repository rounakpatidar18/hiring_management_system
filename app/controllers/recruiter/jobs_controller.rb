class Recruiter::JobsController < ApplicationController
  before_action :authenticate_recruiter!

  def index
    @jobs = current_user.jobs.includes(:job_applications)
  end

  def show
    @job = current_user.jobs.find(params[:id])
    @applications = @job.job_applications.includes(:user)
  end
end
