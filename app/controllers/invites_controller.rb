class InvitesController < ApplicationController
  before_action :authenticate_user!, only: [ :index, :new, :create, :update]

  def index
    @invites = current_user.recieved_invites
  end

  def new
    @invite = Invite.new
    @event = Event.find(params.expect(:event_id))
  end

  def create
    @invite = Invite.build(invite_params)
    @event = Event.find(invite_params[:event_id])
    @invitee = User.find(invite_params[:invitee_id])

    if Invite.where(event_id: @event.id, invitee_id: @invitee.id).exists?
      flash.now[:alert] = "That person has already been invited to this event."
      render :new, status: :unprocessable_entity
    elsif Attendance.where(event_id: @event.id, attendee_id: @invitee.id).exists?
      flash.now[:alert] = "That person is already attending this event"
      render :new, status: :unprocessable_entity
    elsif @invite.save
      redirect_to @event, notice: "Your invite has been sent!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    @invite = Invite.find(params.expect(:id))
    @event = @invite.event
    if params.expect(:decision) == "accept"
      @invite.accept!
      redirect_to @event, notice: "You've accepted the invite to this event!"
    elsif params.expect(:decision) == "decline"
      @invite.decline!
      redirect_to invites_path, notice: "You've declined that invite"
    end
  end

  private

  def invite_params
    params.expect(invite: [:event_id, :invitor_id, :invitee_id])
  end
end
