class PhaseTransitionsController < ApplicationController
  before_action :require_login
  before_action :require_admin
  before_action :set_voting_phase, only: [:new, :create]
  before_action :set_phase_transition, only: [:edit, :update, :destroy]

  def new
    @phase_transition = @voting_phase.phase_transitions.build
    @next_phases = @voting_phase.organization.voting_phases.where('phase_order > ?', @voting_phase.phase_order)
  end

  def create
    @phase_transition = @voting_phase.phase_transitions.build(phase_transition_params)
    
    if @phase_transition.save
      flash[:notice] = "Phase transition was successfully created."
      redirect_to @voting_phase
    else
      @next_phases = @voting_phase.organization.voting_phases.where('phase_order > ?', @voting_phase.phase_order)
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @next_phases = @phase_transition.voting_phase.organization.voting_phases.where('phase_order > ?', @phase_transition.voting_phase.phase_order)
  end

  def update
    if @phase_transition.update(phase_transition_params)
      flash[:notice] = "Phase transition was successfully updated."
      redirect_to @phase_transition.voting_phase
    else
      @next_phases = @phase_transition.voting_phase.organization.voting_phases.where('phase_order > ?', @phase_transition.voting_phase.phase_order)
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    voting_phase = @phase_transition.voting_phase
    @phase_transition.destroy
    
    flash[:notice] = "Phase transition was successfully deleted."
    redirect_to voting_phase
  end
  
  private
  
  def set_voting_phase
    @voting_phase = VotingPhase.find(params[:voting_phase_id])
  end
  
  def set_phase_transition
    @phase_transition = PhaseTransition.find(params[:id])
  end
  
  def phase_transition_params
    params.require(:phase_transition).permit(:next_phase_id, :condition_type, :condition_value)
  end
end
