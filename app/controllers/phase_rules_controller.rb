class PhaseRulesController < ApplicationController
  before_action :require_login
  before_action :require_admin
  before_action :set_voting_phase, only: [:new, :create]
  before_action :set_phase_rule, only: [:edit, :update, :destroy]

  def new
    @phase_rule = @voting_phase.phase_rules.build
  end

  def create
    @phase_rule = @voting_phase.phase_rules.build(phase_rule_params)
    
    if @phase_rule.save
      flash[:notice] = "Rule was successfully created."
      redirect_to @voting_phase
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @phase_rule.update(phase_rule_params)
      flash[:notice] = "Rule was successfully updated."
      redirect_to @phase_rule.voting_phase
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    voting_phase = @phase_rule.voting_phase
    @phase_rule.destroy
    
    flash[:notice] = "Rule was successfully deleted."
    redirect_to voting_phase
  end
  
  private
  
  def set_voting_phase
    @voting_phase = VotingPhase.find(params[:voting_phase_id])
  end
  
  def set_phase_rule
    @phase_rule = PhaseRule.find(params[:id])
  end
  
  def phase_rule_params
    params.require(:phase_rule).permit(:rule_type, :value)
  end
end
