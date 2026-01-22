class CreateFinanceSummaries < ActiveRecord::Migration[8.0]
  def change
    create_table :finance_summaries do |t|
      t.bigint :id
      t.references :politician_id, null: false, foreign_key: true
      t.references :committee_id, null: false, foreign_key: true
      t.integer :cycle
      t.decimal :total_receipts
      t.decimal :total_disbursements
      t.decimal :cash_on_hand_end
      t.decimal :debts_owed_by_committee
      t.date :coverage_start
      t.date :coverage_end
      t.datetime :as_of_fetched_at
      t.datetime :created_at
      t.datetime :updated_at

      t.timestamps
    end
  end
end
