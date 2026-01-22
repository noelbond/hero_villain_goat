class CreateSyncTasks < ActiveRecord::Migration[8.0]
  def change
    create_table :sync_tasks do |t|
      t.bigint :id
      t.references :sync_run_id, null: false, foreign_key: true
      t.string :task_name
      t.string :status
      t.integer :attempt_count
      t.datetime :started_at
      t.datetime :finished_at
      t.references :source_fetch_id, null: false, foreign_key: true
      t.jsonb :meta
      t.datetime :created_at
      t.datetime :updated_at

      t.timestamps
    end
  end
end
