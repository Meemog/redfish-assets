class Asset < ApplicationRecord
  has_many :imports, dependent: :destroy

  validates :name, presence: true
  validates :rack, presence: true
  validates :position, presence: true
  validates :slot, presence: true
end
