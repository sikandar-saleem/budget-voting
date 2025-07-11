class PhaseVoter < ApplicationRecord
  belongs_to :voting_phase
  belongs_to :user
  
  # Role types
  ROLES = %w[voter reviewer admin].freeze
  
  # Validations
  validates :role, presence: true, inclusion: { in: ROLES }
  validates :user_id, uniqueness: { scope: :voting_phase_id, message: "can only have one role per phase" }
  
  # Scopes
  scope :voters, -> { where(role: 'voter') }
  scope :reviewers, -> { where(role: 'reviewer') }
  scope :admins, -> { where(role: 'admin') }
  
  # Check if the user is a voter
  def voter?
    role == 'voter'
  end
  
  # Check if the user is a reviewer
  def reviewer?
    role == 'reviewer'
  end
  
  # Check if the user is an admin
  def admin?
    role == 'admin'
  end
end
