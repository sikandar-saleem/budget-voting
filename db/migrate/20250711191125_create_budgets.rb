class CreateBudgets < ActiveRecord::Migration[8.0]
  def change
    create_table :budgets do |t|
      t.references :organization, null: false, foreign_key: true
      t.decimal :total_amount, null: false, precision: 15, scale: 2
      t.integer :year, null: false
      t.boolean :active, null: false, default: true

      t.timestamps
    end
    
    add_index :budgets, [:organization_id, :year], unique: true
  end
end
