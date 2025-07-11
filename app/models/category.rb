class Category < ApplicationRecord
  belongs_to :organization
  has_many :votes, dependent: :destroy
  has_one :budget_limit, dependent: :destroy
  has_one :impact_assessment, dependent: :destroy
  
  validates :name, presence: true
  validates :name, uniqueness: { scope: :organization_id, message: "should be unique within the organization" }
  
  def total_votes_amount
    votes.sum(:amount)
  end
  
  def percentage_of_total
    total = organization.total_votes_amount
    return 0 if total.zero?
    
    (total_votes_amount / total * 100).round(2)
  end
  
  def exceeds_limit?
    return false unless budget_limit&.active?
    
    percentage_of_total > budget_limit.max_percentage
  end
  
  def remaining_percentage
    return nil unless budget_limit&.active?
    
    [budget_limit.max_percentage - percentage_of_total, 0].max
  end
  
  def has_impact_assessment?
    impact_assessment.present?
  end
end
