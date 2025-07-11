class VotesController < ApplicationController
  before_action :require_login
  before_action :set_category, only: [:new, :create]
  before_action :set_vote, only: [:edit, :update, :destroy]
  before_action :authorize_vote, only: [:edit, :update, :destroy]
  before_action :set_voting_phase, only: [:new, :create]
  before_action :check_user_can_vote_in_phase, only: [:new, :create]

  def new
    @vote = @category.votes.build
    @vote.voting_phase = @voting_phase if @voting_phase
  end

  def create
    @vote = @category.votes.build(vote_params)
    @vote.user = current_user
    @vote.voting_phase = @voting_phase if @voting_phase
    
    if @vote.save
      flash[:notice] = "Vote recorded successfully"
      redirect_to @category
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @category = @vote.category
  end

  def update
    if @vote.update(vote_params)
      flash[:notice] = "Vote updated successfully"
      redirect_to @vote.category
    else
      @category = @vote.category
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    category = @vote.category
    @vote.destroy
    flash[:notice] = "Vote deleted successfully"
    redirect_to category
  end

  private
  
  def set_category
    @category = Category.find(params[:category_id])
  end
  
  def set_vote
    @vote = Vote.find(params[:id])
  end
  
  def set_voting_phase
    if params[:voting_phase_id].present?
      @voting_phase = VotingPhase.find(params[:voting_phase_id])
    else
      @voting_phase = @category.organization.active_phase
    end
  end
  
  def check_user_can_vote_in_phase
    if @voting_phase && !@voting_phase.user_can_vote?(current_user)
      flash[:alert] = "You are not authorized to vote in this phase"
      redirect_to @category
    end
  end
  
  def authorize_vote
    unless @vote.user == current_user || current_user.admin?
      flash[:alert] = "You don't have permission to modify this vote"
      redirect_to @vote.category
    end
  end
  
  def vote_params
    params.require(:vote).permit(:amount)
  end
end
