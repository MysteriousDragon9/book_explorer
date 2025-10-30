class Review < ApplicationRecord
  belongs_to :book

  validates :rating, inclusion: { in: 1..5 }
  validates :body, presence: true
end
