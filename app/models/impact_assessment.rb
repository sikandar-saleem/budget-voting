class ImpactAssessment < ApplicationRecord
  belongs_to :category
  
  # Validations
  validates :sustainability_rating, numericality: { only_integer: true, greater_than_or_equal_to: 1, less_than_or_equal_to: 10 }, allow_nil: true
  validates :cost_efficiency_rating, numericality: { only_integer: true, greater_than_or_equal_to: 1, less_than_or_equal_to: 10 }, allow_nil: true
  validates :people_impacted, numericality: { only_integer: true, greater_than_or_equal_to: 0 }, allow_nil: true
  validates :implementation_duration, numericality: { only_integer: true, greater_than_or_equal_to: 0 }, allow_nil: true
  
  # Methods
  def overall_impact_score
    return nil unless [sustainability_rating, cost_efficiency_rating, people_impacted].all?
    
    # Calculate weighted score based on sustainability, cost efficiency and people impacted
    # Higher score is better
    (sustainability_rating * 0.4) + (cost_efficiency_rating * 0.3) + 
      (normalized_people_impact * 0.3)
  end
  
  def implementation_time_in_months
    return nil unless implementation_duration
    
    implementation_duration
  end
  
  private
  
  # Normalize people_impacted to a 1-10 scale for scoring purposes
  def normalized_people_impact
    return nil unless people_impacted
    
    # Simple logarithmic scale: log10(people_impacted + 1) * 3
    # This gives a reasonable curve: 10 people = 3, 100 people = 6, 1000 people = 9
    [[(Math.log10(people_impacted + 1) * 3).round, 10].min, 1].max
  end
end
