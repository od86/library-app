class Manga < ApplicationRecord
  validates :name, :author, :chapters, presence: true
end
