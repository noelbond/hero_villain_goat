class CreateCommitteeMemberships < ActiveRecord::Migration[8.0]
  def change
    create_table :committee_memberships do |t|
      t.bigint :id
      t.references :politician_id, null: false, foreign_key: true
      t.references :committee_id, null: false, foreign_key: true
      t.integer :cycle
      t.string :relationship_type
      t.boolean :is_principal
      t.datetime :created_at
      t.datetime :updated_at

      t.timestamps
    end
  end
end
