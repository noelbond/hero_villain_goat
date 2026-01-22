class CreateTopContributors < ActiveRecord::Migration[8.0]
  def change
    create_table :top_contributors do |t|
      t.bigint :id
      t.references :politician_id, null: false, foreign_key: true
      t.integer :cycle
      t.string :contributor_type
      t.decimal :min_threshold
      t.integer :limit_count
      t.jsonb :rows
      t.datetime :computed_at
      t.datetime :created_at
      t.datetime :updated_at

      t.timestamps
    end
  end
end
