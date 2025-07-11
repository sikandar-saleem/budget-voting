class DashboardController < ApplicationController
  before_action :require_login
  before_action :require_admin

  def index
    @organizations = Organization.all
    @categories = Category.all.includes(:organization, :budget_limit)
    @budgets = Budget.where(active: true).includes(:organization)
    
    # Categories with budget limits
    @categories_with_limits = Category.joins(:budget_limit).where(budget_limits: { active: true })
    
    # Categories exceeding limits
    @categories_exceeding_limits = @categories_with_limits.select(&:exceeds_limit?)
    
    # Voting phases
    @active_phases = VotingPhase.where(status: 'active').includes(:organization)
    @pending_phases = VotingPhase.where(status: 'pending').includes(:organization)
    @completed_phases = VotingPhase.where(status: 'completed').includes(:organization).order(updated_at: :desc).limit(5)
    
    # Phases ending soon
    @phases_ending_soon = @active_phases.select { |phase| (phase.end_date.to_date - Date.current).to_i <= 3 }
  end
end
