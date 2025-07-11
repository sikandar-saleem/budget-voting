class VotingPhase < ApplicationRecord
  belongs_to :organization
  
  has_many :phase_rules, dependent: :destroy
  has_many :phase_voters, dependent: :destroy
  has_many :voters, through: :phase_voters, source: :user
  has_many :votes, dependent: :restrict_with_error
  has_many :phase_transitions, dependent: :destroy
  has_many :incoming_transitions, class_name: 'PhaseTransition', foreign_key: 'next_phase_id', dependent: :destroy
  
  # Status values
  STATUSES = %w[pending active completed cancelled].freeze
  
  # Validations
  validates :name, presence: true
  validates :start_date, presence: true
  validates :end_date, presence: true
  validates :status, presence: true, inclusion: { in: STATUSES }
  validates :phase_order, presence: true, numericality: { only_integer: true, greater_than: 0 }
  validates :phase_order, uniqueness: { scope: :organization_id, message: "must be unique within the organization" }
  validate :end_date_after_start_date
  
  # Scopes
  scope :pending, -> { where(status: 'pending') }
  scope :active, -> { where(status: 'active') }
  scope :completed, -> { where(status: 'completed') }
  scope :ordered, -> { order(:phase_order) }
  
  # Check if the phase is active
  def active?
    status == 'active'
  end
  
  # Check if the phase is completed
  def completed?
    status == 'completed'
  end
  
  # Check if the phase is pending
  def pending?
    status == 'pending'
  end
  
  # Check if the phase is cancelled
  def cancelled?
    status == 'cancelled'
  end
  
  # Get the next phase based on order
  def next_phase
    organization.voting_phases.where('phase_order > ?', phase_order).order(:phase_order).first
  end
  
  # Get the previous phase based on order
  def previous_phase
    organization.voting_phases.where('phase_order < ?', phase_order).order(phase_order: :desc).first
  end
  
  # Activate the phase
  def activate!
    return false if active?
    
    VotingPhase.transaction do
      organization.voting_phases.active.update_all(status: 'completed')
      update!(status: 'active')
    end
    true
  rescue ActiveRecord::RecordInvalid => e
    errors.add(:base, "Failed to activate phase: #{e.message}")
    false
  end
  
  # Complete the phase
  def complete!
    return false unless active?
    
    update(status: 'completed')
    
    # Check for automatic transition to next phase
    transitions = phase_transitions.includes(:next_phase)
    transitions.each do |transition|
      if transition.should_transition?
        transition.next_phase.activate!
        break
      end
    end
    
    true
  rescue ActiveRecord::RecordInvalid => e
    errors.add(:base, "Failed to complete phase: #{e.message}")
    false
  end
  
  # Check if a user can vote in this phase
  def user_can_vote?(user)
    return false unless active?
    return false if Time.current < start_date || Time.current > end_date
    
    phase_voters.exists?(user: user)
  end
  
  # Get rule value by type
  def rule_value(rule_type)
    rule = phase_rules.find_by(rule_type: rule_type)
    rule&.value
  end
  
  private
  
  def end_date_after_start_date
    return if end_date.blank? || start_date.blank?
    
    if end_date <= start_date
      errors.add(:end_date, "must be after the start date")
    end
  end
end
