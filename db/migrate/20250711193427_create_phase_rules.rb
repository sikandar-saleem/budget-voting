class CreatePhaseRules < ActiveRecord::Migration[8.0]
  def change
    create_table :phase_rules do |t|
      t.references :voting_phase, null: false, foreign_key: true
      t.string :rule_type, null: false
      t.string :value, null: false

      t.timestamps
    end
    
    add_index :phase_rules, [:voting_phase_id, :rule_type], unique: true
  end
end
