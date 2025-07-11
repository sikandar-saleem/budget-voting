class PhaseVotersController < ApplicationController
  before_action :require_login
  before_action :require_admin
  before_action :set_voting_phase, only: [:new, :create]
  before_action :set_phase_voter, only: [:edit, :update, :destroy]

  def new
    @phase_voter = @voting_phase.phase_voters.build
    @users = User.all
  end

  def create
    @phase_voter = @voting_phase.phase_voters.build(phase_voter_params)
    
    if @phase_voter.save
      flash[:notice] = "Voter was successfully added to the phase."
      redirect_to @voting_phase
    else
      @users = User.all
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @users = User.all
  end

  def update
    if @phase_voter.update(phase_voter_params)
      flash[:notice] = "Voter role was successfully updated."
      redirect_to @phase_voter.voting_phase
    else
      @users = User.all
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    voting_phase = @phase_voter.voting_phase
    @phase_voter.destroy
    
    flash[:notice] = "Voter was successfully removed from the phase."
    redirect_to voting_phase
  end
  
  private
  
  def set_voting_phase
    @voting_phase = VotingPhase.find(params[:voting_phase_id])
  end
  
  def set_phase_voter
    @phase_voter = PhaseVoter.find(params[:id])
  end
  
  def phase_voter_params
    params.require(:phase_voter).permit(:user_id, :role)
  end
end
