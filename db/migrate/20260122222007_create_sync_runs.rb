class CreateSyncRuns < ActiveRecord::Migration[8.0]
  def change
    create_table :sync_runs do |t|
      t.bigint :id
      t.references :politician_id, null: false, foreign_key: true
      t.string :reason
      t.string :status
      t.datetime :started_at
      t.datetime :finished_at
      t.datetime :created_at
      t.datetime :updated_at

      t.timestamps
    end
  end
end
