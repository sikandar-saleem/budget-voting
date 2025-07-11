class CreateVotingPhases < ActiveRecord::Migration[8.0]
  def change
    create_table :voting_phases do |t|
      t.string :name, null: false
      t.text :description
      t.references :organization, null: false, foreign_key: true
      t.datetime :start_date, null: false
      t.datetime :end_date, null: false
      t.string :status, null: false, default: 'pending'
      t.integer :phase_order, null: false

      t.timestamps
    end
    
    add_index :voting_phases, [:organization_id, :phase_order], unique: true
    add_index :voting_phases, [:organization_id, :status]
  end
end
