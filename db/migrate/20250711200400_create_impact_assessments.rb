class CreateImpactAssessments < ActiveRecord::Migration[8.0]
  def change
    create_table :impact_assessments do |t|
      t.references :category, null: false, foreign_key: true
      t.integer :sustainability_rating
      t.integer :people_impacted
      t.integer :implementation_duration
      t.integer :cost_efficiency_rating
      t.text :description

      t.timestamps
    end
  end
end
