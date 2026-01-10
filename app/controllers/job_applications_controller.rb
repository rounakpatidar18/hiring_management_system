class JobApplicationsController < ApplicationController
  before_action :authenticate_candidate!

  def create
    job = Job.find(params[:job_id])
    application = job.job_applications.create!(
      user: current_user,
      resume: params[:resume]
    )
    ApplicationMailer.applied(application).deliver_later
    redirect_to jobs_path, notice: "Applied successfully"
  end
end
