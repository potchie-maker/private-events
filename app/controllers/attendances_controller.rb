class AttendancesController < ApplicationController
  before_action :authenticate_user!, only: [ :create, :destroy ]
  before_action :set_attendance, only: [ :destroy ]

  def create
    @event = Event.find(attendance_params)
    @attendance = current_user.attendances.build(event: @event)

    if Attendance.where(event_id: @event.id, attendee_id: current_user.id).exists?
      flash.now[:alert] = "You are already attending this event"
      render "events/show", status: :unprocessable_entity
    elsif @attendance.save
      redirect_to @event, notice: "You are attending this event!"
    else
      flash.now[:alert] = "The submission failed."
      render "events/show", status: :unprocessable_entity
    end
  end

  def destroy
    @event = @attendance.event
    @attendance.destroy!
    redirect_to event_path(@event)
  end

  private

  def set_attendance
    @attendance = Attendance.find(params.expect(:id))
  end

  def attendance_params
    params.expect(:event_id)
  end
end
