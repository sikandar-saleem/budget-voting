class User < ApplicationRecord
  has_secure_password
  
  has_many :votes, dependent: :destroy
  has_many :phase_voters, dependent: :destroy
  has_many :voting_phases, through: :phase_voters
  
  validates :email, presence: true, uniqueness: true, 
            format: { with: URI::MailTo::EMAIL_REGEXP, message: "must be a valid email address" }
  validates :name, presence: true
  validates :role, presence: true, inclusion: { in: %w(admin user), message: "%{value} is not a valid role" }
  
  def admin?
    role == 'admin'
  end
  
  def role_in_phase(phase)
    voter = phase_voters.find_by(voting_phase: phase)
    voter&.role
  end
  
  def can_vote_in_phase?(phase)
    phase.user_can_vote?(self)
  end
  
  def votes_in_phase(phase)
    votes.in_phase(phase)
  end
  
  def categories_voted_in_phase(phase)
    votes.in_phase(phase).select(:category_id).distinct.count
  end
  
  def total_votes_in_phase(phase)
    votes.in_phase(phase).count
  end
  
  def total_amount_in_phase(phase)
    votes.in_phase(phase).sum(:amount)
  end
end
