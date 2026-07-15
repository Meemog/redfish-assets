class Asset < ApplicationRecord
  has_many :imports, dependent: :destroy
end
