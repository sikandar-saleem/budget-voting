class CreateBudgetLimits < ActiveRecord::Migration[8.0]
  def change
    create_table :budget_limits do |t|
      t.references :category, null: false, foreign_key: true, index: { unique: true }
      t.decimal :max_percentage, null: false, precision: 5, scale: 2
      t.boolean :active, null: false, default: true

      t.timestamps
    end
  end
end
