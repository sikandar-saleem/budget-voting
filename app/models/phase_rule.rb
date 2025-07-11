class PhaseRule < ApplicationRecord
  belongs_to :voting_phase
  
  # Rule types
  RULE_TYPES = %w[
    min_votes_required
    max_votes_allowed
    min_vote_amount
    max_vote_amount
    min_categories_required
    max_categories_allowed
    require_comment
    allow_edit
  ].freeze
  
  # Validations
  validates :rule_type, presence: true, inclusion: { in: RULE_TYPES }
  validates :value, presence: true
  validates :rule_type, uniqueness: { scope: :voting_phase_id, message: "can only have one rule of each type per phase" }
  validate :validate_value_format
  
  # Get the typed value based on the rule type
  def typed_value
    case rule_type
    when 'min_votes_required', 'max_votes_allowed', 'min_categories_required', 'max_categories_allowed'
      value.to_i
    when 'min_vote_amount', 'max_vote_amount'
      value.to_f
    when 'require_comment', 'allow_edit'
      value.downcase == 'true'
    else
      value
    end
  end
  
  private
  
  def validate_value_format
    case rule_type
    when 'min_votes_required', 'max_votes_allowed', 'min_categories_required', 'max_categories_allowed'
      unless value.to_i.to_s == value && value.to_i >= 0
        errors.add(:value, "must be a non-negative integer for #{rule_type}")
      end
    when 'min_vote_amount', 'max_vote_amount'
      unless value.to_f.to_s == value || value.to_i.to_s == value
        errors.add(:value, "must be a number for #{rule_type}")
      end
    when 'require_comment', 'allow_edit'
      unless %w[true false].include?(value.downcase)
        errors.add(:value, "must be 'true' or 'false' for #{rule_type}")
      end
    end
  end
end
