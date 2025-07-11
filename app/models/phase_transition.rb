class PhaseTransition < ApplicationRecord
  belongs_to :voting_phase
  belongs_to :next_phase, class_name: 'VotingPhase'
  
  # Condition types
  CONDITION_TYPES = %w[
    date_reached
    min_votes_reached
    min_vote_amount_reached
    min_categories_reached
    manual
  ].freeze
  
  # Validations
  validates :condition_type, presence: true, inclusion: { in: CONDITION_TYPES }
  validates :condition_value, presence: true
  validates :next_phase_id, uniqueness: { scope: :voting_phase_id, message: "can only have one transition to the same next phase" }
  validate :next_phase_is_not_self
  validate :next_phase_order_is_greater
  validate :validate_condition_value_format
  
  # Check if the transition condition is met
  def should_transition?
    case condition_type
    when 'date_reached'
      Time.current >= Time.parse(condition_value)
    when 'min_votes_reached'
      voting_phase.votes.count >= condition_value.to_i
    when 'min_vote_amount_reached'
      voting_phase.votes.sum(:amount) >= condition_value.to_f
    when 'min_categories_reached'
      voting_phase.votes.select(:category_id).distinct.count >= condition_value.to_i
    when 'manual'
      false # Manual transitions are triggered by admins
    else
      false
    end
  end
  
  private
  
  def next_phase_is_not_self
    if voting_phase_id == next_phase_id
      errors.add(:next_phase_id, "cannot transition to itself")
    end
  end
  
  def next_phase_order_is_greater
    if next_phase && voting_phase && next_phase.phase_order <= voting_phase.phase_order
      errors.add(:next_phase_id, "must have a higher order than the current phase")
    end
  end
  
  def validate_condition_value_format
    case condition_type
    when 'date_reached'
      begin
        Time.parse(condition_value)
      rescue ArgumentError
        errors.add(:condition_value, "must be a valid date/time for date_reached")
      end
    when 'min_votes_reached', 'min_categories_reached'
      unless condition_value.to_i.to_s == condition_value && condition_value.to_i >= 0
        errors.add(:condition_value, "must be a non-negative integer for #{condition_type}")
      end
    when 'min_vote_amount_reached'
      unless condition_value.to_f.to_s == condition_value || condition_value.to_i.to_s == condition_value
        errors.add(:condition_value, "must be a number for #{condition_type}")
      end
    end
  end
end
