class School < ApplicationRecord
  has_many :school_memberships
  has_many :users, through: :school_memberships

  has_many :teachers
  has_many :students
  has_many :parents
  has_many :courses
end