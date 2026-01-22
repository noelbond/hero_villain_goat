class SyncTask < ApplicationRecord
  belongs_to :sync_run_id
  belongs_to :source_fetch_id
end
