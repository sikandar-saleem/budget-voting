class Organization < ApplicationRecord
  has_many :categories, dependent: :destroy
  has_many :budgets, dependent: :destroy
  has_many :voting_phases, dependent: :destroy
  
  validates :name, presence: true, uniqueness: true
  
  def active_budget
    budgets.find_by(active: true)
  end
  
  def total_votes_amount
    categories.joins(:votes).sum('votes.amount')
  end
  
  def category_percentage(category)
    total = total_votes_amount
    return 0 if total.zero?
    
    (category.votes.sum(:amount) / total * 100).round(2)
  end
  
  def active_phase
    voting_phases.find_by(status: 'active')
  end
  
  def next_pending_phase
    voting_phases.pending.ordered.first
  end
  
  def create_default_phases!
    return false if voting_phases.exists?
    
    VotingPhase.transaction do
      # Phase 1: Proposal Phase
      proposal_phase = voting_phases.create!(
        name: "Proposal Phase",
        description: "Submit initial proposals for budget allocation",
        start_date: Date.current,
        end_date: Date.current + 7.days,
        status: 'pending',
        phase_order: 1
      )
      
      # Phase 2: Review Phase
      review_phase = voting_phases.create!(
        name: "Review Phase",
        description: "Review and discuss proposals",
        start_date: Date.current + 8.days,
        end_date: Date.current + 14.days,
        status: 'pending',
        phase_order: 2
      )
      
      # Phase 3: Final Voting Phase
      final_phase = voting_phases.create!(
        name: "Final Voting Phase",
        description: "Cast final votes on approved proposals",
        start_date: Date.current + 15.days,
        end_date: Date.current + 21.days,
        status: 'pending',
        phase_order: 3
      )
      
      # Create transitions
      PhaseTransition.create!(
        voting_phase: proposal_phase,
        next_phase: review_phase,
        condition_type: 'date_reached',
        condition_value: proposal_phase.end_date.to_s
      )
      
      PhaseTransition.create!(
        voting_phase: review_phase,
        next_phase: final_phase,
        condition_type: 'date_reached',
        condition_value: review_phase.end_date.to_s
      )
    end
    
    true
  rescue ActiveRecord::RecordInvalid => e
    errors.add(:base, "Failed to create default phases: #{e.message}")
    false
  end
end
