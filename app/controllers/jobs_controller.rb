class JobsController < ApplicationController
  before_action :authenticate_recruiter!, only: %i[new create]

  def index
    @jobs = Job.all
  end

  def new
    @job = current_user.jobs.build
  end

  def create
    @job = current_user.jobs.build(job_params)
    if @job.save
      redirect_to jobs_path, notice: "Job posted successfully"
    else
      render :new
    end
  end
  def show
    @job = Job.find(params[:id])
  end
  private

  def job_params
    params.require(:job).permit(:title, :description, :location)
  end
end
