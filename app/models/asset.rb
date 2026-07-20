class Asset < ApplicationRecord
  has_many :imports, dependent: :destroy
  belongs_to :server_rack

  validates :name, presence: true
  validates :position, presence: true
  validates :slot, presence: true
end
