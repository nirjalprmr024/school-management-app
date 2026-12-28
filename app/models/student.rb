class Student < ApplicationRecord
  belongs_to :user
  belongs_to :school

  has_many :parent_students
  has_many :parents, through: :parent_students

  has_many :enrollments
  has_many :courses, through: :enrollments
end