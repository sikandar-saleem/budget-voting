class AddVotingPhaseToVotes < ActiveRecord::Migration[8.0]
  def change
    add_reference :votes, :voting_phase, null: true, foreign_key: true
    add_index :votes, [:user_id, :category_id, :voting_phase_id], unique: true
  end
end
