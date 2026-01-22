class CreateSpendingBuckets < ActiveRecord::Migration[8.0]
  def change
    create_table :spending_buckets do |t|
      t.bigint :id
      t.references :politician_id, null: false, foreign_key: true
      t.integer :cycle
      t.jsonb :buckets
      t.datetime :computed_at
      t.datetime :created_at
      t.datetime :updated_at

      t.timestamps
    end
  end
end
