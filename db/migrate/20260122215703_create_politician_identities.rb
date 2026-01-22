class CreatePoliticianIdentities < ActiveRecord::Migration[8.0]
  def change
    create_table :politician_identities do |t|
      t.bigint :id
      t.references :politician_id, null: false, foreign_key: true
      t.string :provider
      t.string :external_id
      t.jsonb :metadata
      t.datetime :created_at
      t.datetime :updated_at

      t.timestamps
    end
  end
end
