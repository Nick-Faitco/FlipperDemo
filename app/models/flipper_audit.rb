class FlipperAudit < ApplicationRecord
  belongs_to :user, optional: true
end
