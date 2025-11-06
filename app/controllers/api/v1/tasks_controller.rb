module Api
  module V1
    class TasksController < ApplicationController
      before_action :set_task, only: %i[update destroy]

      def index
        @tasks = Task.all

        render json: @tasks.to_json, status: :ok
      end

      def update
        @task.update!(task_params)

        render json: @task.to_json, status: :ok
      rescue
        render json: { message: @task.errors }, status: :unprocessable_entity
      end

      def create
        task = Task.create!(task_params)

        render json: task.to_json, status: :ok
      rescue StandardError => e
        render json: { message: e.message }, status: :unprocessable_entity
      end

      def destroy
        @task.destroy!

        head :ok
      end

      private

      def set_task
        @task = Task.find(params[:id])
      end

      def task_params
        params.permit(:title, :description, :status)
      end
    end
  end
end
