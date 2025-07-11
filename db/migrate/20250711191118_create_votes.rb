class CreateVotes < ActiveRecord::Migration[8.0]
  def change
    create_table :votes do |t|
      t.references :user, null: false, foreign_key: true
      t.references :category, null: false, foreign_key: true
      t.decimal :amount, null: false, precision: 10, scale: 2

      t.timestamps
    end
    
    add_index :votes, [:user_id, :category_id]
  end
end
