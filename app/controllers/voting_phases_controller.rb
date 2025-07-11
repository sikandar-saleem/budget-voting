class VotingPhasesController < ApplicationController
  before_action :require_login
  before_action :require_admin, except: [:index, :show, :report]
  before_action :set_organization, only: [:index, :new, :create]
  before_action :set_voting_phase, only: [:show, :edit, :update, :destroy, :activate, :complete, :report]
  
  def index
    @voting_phases = @organization.voting_phases
    
    # Filter by status
    if params[:status].present?
      @voting_phases = @voting_phases.where(status: params[:status])
    end
    
    # Filter by start date
    if params[:start_date].present?
      @voting_phases = @voting_phases.where('start_date >= ?', params[:start_date])
    end
    
    # Filter by end date
    if params[:end_date].present?
      @voting_phases = @voting_phases.where('end_date <= ?', params[:end_date])
    end
    
    # Sort results
    if params[:sort_by].present?
      case params[:sort_by]
      when 'start_date_desc'
        @voting_phases = @voting_phases.order(start_date: :desc)
      when 'start_date_asc'
        @voting_phases = @voting_phases.order(start_date: :asc)
      when 'end_date_desc'
        @voting_phases = @voting_phases.order(end_date: :desc)
      when 'end_date_asc'
        @voting_phases = @voting_phases.order(end_date: :asc)
      when 'name'
        @voting_phases = @voting_phases.order(:name)
      end
    else
      # Default sorting
      @voting_phases = @voting_phases.ordered
    end
  end

  def show
    @phase_rules = @voting_phase.phase_rules
    @phase_voters = @voting_phase.phase_voters.includes(:user)
    @phase_transitions = @voting_phase.phase_transitions.includes(:next_phase)
    @votes = @voting_phase.votes.includes(:user, :category)
    @user_can_vote = @voting_phase.user_can_vote?(current_user)
  end

  def new
    @voting_phase = @organization.voting_phases.build
  end

  def create
    @voting_phase = @organization.voting_phases.build(voting_phase_params)
    
    if @voting_phase.save
      flash[:notice] = "Voting phase was successfully created."
      redirect_to @voting_phase
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @voting_phase.update(voting_phase_params)
      flash[:notice] = "Voting phase was successfully updated."
      redirect_to @voting_phase
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    organization = @voting_phase.organization
    
    begin
      @voting_phase.destroy
      flash[:notice] = "Voting phase was successfully deleted."
    rescue ActiveRecord::DeleteRestrictionError => e
      flash[:alert] = "Cannot delete voting phase with associated votes. Please delete the votes first or complete the phase."
    end
    
    redirect_to organization_voting_phases_path(organization)
  end
  
  def activate
    if @voting_phase.activate!
      flash[:notice] = "Voting phase was successfully activated."
    else
      flash[:alert] = "Failed to activate voting phase: #{@voting_phase.errors.full_messages.to_sentence}"
    end
    
    redirect_to @voting_phase
  end
  
  def complete
    if @voting_phase.complete!
      flash[:notice] = "Voting phase was successfully completed."
    else
      flash[:alert] = "Failed to complete voting phase: #{@voting_phase.errors.full_messages.to_sentence}"
    end
    
    redirect_to @voting_phase
  end
  
  def report
    @categories = @voting_phase.organization.categories
    @votes_by_category = @voting_phase.votes.group(:category_id).sum(:amount)
    @votes_by_user = @voting_phase.votes.group(:user_id).sum(:amount)
    @total_votes = @voting_phase.votes.count
    @total_amount = @voting_phase.votes.sum(:amount)
  end
  
  private
  
  def set_organization
    @organization = Organization.find(params[:organization_id])
  end
  
  def set_voting_phase
    @voting_phase = VotingPhase.find(params[:id])
  end
  
  def voting_phase_params
    params.require(:voting_phase).permit(:name, :description, :start_date, :end_date, :phase_order)
  end
end
