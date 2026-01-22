class CreateContributionFacts < ActiveRecord::Migration[8.0]
  def change
    create_table :contribution_facts do |t|
      t.bigint :id
      t.references :politician_id, null: false, foreign_key: true
      t.references :committee_id, null: false, foreign_key: true
      t.integer :cycle
      t.string :contributor_kind
      t.string :contributor_name
      t.string :contributor_committee_id
      t.string :contributor_city
      t.string :contributor_state
      t.string :contributor_employer
      t.string :contributor_occupation
      t.decimal :amount
      t.date :contribution_date
      t.string :transaction_id
      t.datetime :as_of_fetched_at
      t.datetime :created_at
      t.datetime :updated_at

      t.timestamps
    end
  end
end
