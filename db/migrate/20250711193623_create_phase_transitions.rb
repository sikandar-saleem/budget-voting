class CreatePhaseTransitions < ActiveRecord::Migration[8.0]
  def change
    create_table :phase_transitions do |t|
      t.references :voting_phase, null: false, foreign_key: true
      t.references :next_phase, null: false
      t.string :condition_type, null: false
      t.string :condition_value, null: false

      t.timestamps
    end
    
    add_foreign_key :phase_transitions, :voting_phases, column: :next_phase_id
    add_index :phase_transitions, [:voting_phase_id, :next_phase_id], unique: true
  end
end
