class JobApplicationsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_application, only: [ :shortlist, :reject ]

  # -------------------------
  # Candidate actions
  # -------------------------
  before_action :authenticate_candidate!, only: [ :create ]

  def create
    job = Job.find(params[:job_id])

    application = job.job_applications.create!(
      user: current_user,
      resume: params[:resume]
    )
    ApplicationMailer.applied(application).deliver_later
    redirect_to jobs_path, notice: "Applied successfully"
  end

  # -------------------------
  # Recruiter actions
  # -------------------------
  before_action :authenticate_recruiter!, only: [ :shortlist, :reject ]

  def shortlist
    @application.shortlisted!

    respond_to do |format|
      format.turbo_stream
      format.html { redirect_back fallback_location: root_path }
    end
  end

  def reject
    @application.rejected!

    respond_to do |format|
      format.turbo_stream
      format.html { redirect_back fallback_location: root_path }
    end
  end

  private

  def set_application
    @application = JobApplication.find(params[:id])
  end
end
