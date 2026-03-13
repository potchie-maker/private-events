class UsersController < ApplicationController
  before_action :set_user, only: %i[ show ]

  def show
    # @created_events = @user.created_events
  end

  private

  def set_user
    @user = User.find(params.expect(:id))
  end
end
