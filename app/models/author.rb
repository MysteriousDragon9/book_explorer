class Author < ApplicationRecord
  has_many :books, dependent: :destroy

  validates :name, presence: true
  validates :open_library_id, presence: true, uniqueness: true
end
