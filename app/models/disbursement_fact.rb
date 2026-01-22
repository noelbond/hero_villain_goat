class DisbursementFact < ApplicationRecord
  belongs_to :politician_id
  belongs_to :committee_id
end
