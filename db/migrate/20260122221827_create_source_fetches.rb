class CreateSourceFetches < ActiveRecord::Migration[8.0]
  def change
    create_table :source_fetches do |t|
      t.bigint :id
      t.string :provider
      t.string :endpoint
      t.jsonb :params
      t.integer :http_status
      t.jsonb :response_json
      t.string :response_hash
      t.datetime :fetched_at
      t.string :error_class
      t.text :error_message
      t.datetime :created_at
      t.datetime :updated_at

      t.timestamps
    end
  end
end
