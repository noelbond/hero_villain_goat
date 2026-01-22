class CreateDisbursementFacts < ActiveRecord::Migration[8.0]
  def change
    create_table :disbursement_facts do |t|
      t.bigint :id
      t.references :politician_id, null: false, foreign_key: true
      t.references :committee_id, null: false, foreign_key: true
      t.integer :cycle
      t.string :recipient_name
      t.string :recipient_city
      t.string :recipient_state
      t.decimal :amount
      t.date :disbursement_date
      t.text :purpose
      t.string :category
      t.string :transaction_id
      t.datetime :as_of_fetched_at
      t.datetime :created_at
      t.datetime :updated_at

      t.timestamps
    end
  end
end
