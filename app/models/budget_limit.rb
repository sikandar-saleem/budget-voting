class BudgetLimit < ApplicationRecord
  belongs_to :category
  
  validates :max_percentage, presence: true, 
            numericality: { greater_than: 0, less_than_or_equal_to: 100, message: "must be between 0 and 100" }
  validates :category_id, uniqueness: { message: "can only have one budget limit" }
  
  # Ensure we don't have multiple active limits for the same category
  validate :only_one_active_per_category, if: :active?
  
  private
  
  def only_one_active_per_category
    if active? && BudgetLimit.where(category_id: category_id, active: true).where.not(id: id).exists?
      errors.add(:active, "cannot have multiple active budget limits for the same category")
    end
  end
end
