class Book < ApplicationRecord
  belongs_to :author
  has_many :reviews, dependent: :destroy

  validates :title, presence: true
  validates :open_library_work_id, presence: true, uniqueness: true
  validates :first_publish_year, numericality: { only_integer: true }, allow_nil: true
end
