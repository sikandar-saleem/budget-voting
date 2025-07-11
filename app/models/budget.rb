class Budget < ApplicationRecord
  belongs_to :organization
  
  validates :total_amount, presence: true, numericality: { greater_than: 0 }
  validates :year, presence: true, numericality: { only_integer: true }
  validates :year, uniqueness: { scope: :organization_id, message: "should be unique per organization" }
  
  # Ensure only one active budget per organization
  validate :only_one_active_per_organization, if: :active?
  
  private
  
  def only_one_active_per_organization
    if active? && Budget.where(organization_id: organization_id, active: true).where.not(id: id).exists?
      errors.add(:active, "cannot have multiple active budgets for the same organization")
    end
  end
end
