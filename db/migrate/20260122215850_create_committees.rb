class CreateCommittees < ActiveRecord::Migration[8.0]
  def change
    create_table :committees do |t|
      t.bigint :id
      t.string :provider
      t.string :external_id
      t.string :name
      t.string :committee_type
      t.string :designation
      t.string :filing_frequency
      t.string :party
      t.datetime :created_at
      t.datetime :updated_at

      t.timestamps
    end
  end
end
