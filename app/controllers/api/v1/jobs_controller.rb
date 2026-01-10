# app/controllers/api/v1/jobs_controller.rb
module Api
  module V1
    class JobsController < ApplicationController
      # Optional: skip Devise authentication for API
      skip_before_action :authenticate_user!, raise: false

      # GET /api/v1/jobs
      def index
        jobs = Job.all
        render json: jobs, status: :ok
      end

      # Optional: show a single job
      # GET /api/v1/jobs/:id
      def show
        job = Job.find(params[:id])
        render json: job, status: :ok
      end
    end
  end
end
