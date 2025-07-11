class CreatePhaseVoters < ActiveRecord::Migration[8.0]
  def change
    create_table :phase_voters do |t|
      t.references :voting_phase, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true
      t.string :role, null: false, default: 'voter'

      t.timestamps
    end
    
    add_index :phase_voters, [:voting_phase_id, :user_id], unique: true
  end
end
