class EventsController < ApplicationController
  before_action :authenticate_user!, only: [ :new, :create ]
  before_action :set_event, only: %i[ show ]

  def index
    @events = Event.all
  end

  def show
  end

  def new
    @event = Event.new
  end

  def create
    @event = current_user.created_events.build(event_params)
    if @event.save
      redirect_to events_path
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def set_event
    @event = Event.find(params.expect(:id))
  end

  def event_params
    params.expect(event: [:title, :event_date, :location])
  end
end
