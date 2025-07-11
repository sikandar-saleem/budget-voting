class Vote < ApplicationRecord
  belongs_to :user
  belongs_to :category
  belongs_to :voting_phase, optional: true
  
  validates :amount, presence: true, numericality: { greater_than: 0 }
  
  validate :check_budget_limit, if: -> { category.present? && !skip_budget_limit_validation }
  validate :check_voting_phase_rules, if: -> { voting_phase.present? && !skip_voting_phase_validation }
  validate :check_user_can_vote_in_phase, if: -> { voting_phase.present? && !skip_voting_phase_validation }
  
  after_save :update_total_votes
  after_destroy :update_total_votes
  
  attr_accessor :skip_budget_limit_validation, :skip_voting_phase_validation
  
  # Scopes
  scope :in_phase, ->(phase) { where(voting_phase: phase) }
  scope :by_user, ->(user) { where(user: user) }
  
  private
  
  def check_budget_limit
    return unless category.budget_limit&.active?
    
    # Calculate what the percentage would be after this vote
    existing_votes = category.votes.where.not(id: id).sum(:amount)
    total_votes = category.organization.total_votes_amount - (persisted? ? amount_was : 0) + amount
    
    return if total_votes.zero?
    
    new_percentage = ((existing_votes + amount) / total_votes * 100).round(2)
    
    if new_percentage > category.budget_limit.max_percentage
      errors.add(:amount, "would exceed the maximum budget limit of #{category.budget_limit.max_percentage}% for this category")
    end
  end
  
  def check_voting_phase_rules
    # Check min/max vote amount rules
    if min_amount = voting_phase.rule_value('min_vote_amount')
      if amount < min_amount.to_f
        errors.add(:amount, "must be at least #{min_amount}")
      end
    end
    
    if max_amount = voting_phase.rule_value('max_vote_amount')
      if amount > max_amount.to_f
        errors.add(:amount, "cannot exceed #{max_amount}")
      end
    end
    
    # Check max votes per user rule
    if max_votes = voting_phase.rule_value('max_votes_allowed')
      user_votes_count = user.votes.in_phase(voting_phase).where.not(id: id).count
      if user_votes_count >= max_votes.to_i
        errors.add(:base, "You have reached the maximum number of votes (#{max_votes}) allowed in this phase")
      end
    end
    
    # Check max categories per user rule
    if max_categories = voting_phase.rule_value('max_categories_allowed')
      user_categories_count = user.votes.in_phase(voting_phase).where.not(id: id).select(:category_id).distinct.count
      if user_categories_count >= max_categories.to_i && !user.votes.in_phase(voting_phase).where(category: category).where.not(id: id).exists?
        errors.add(:base, "You have reached the maximum number of categories (#{max_categories}) allowed in this phase")
      end
    end
  end
  
  def check_user_can_vote_in_phase
    unless voting_phase.user_can_vote?(user)
      errors.add(:base, "You are not authorized to vote in this phase")
    end
  end
  
  def update_total_votes
    # This could trigger ActionCable updates or other notifications
    # We'll implement this later if needed
  end
end
