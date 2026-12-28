class Course < ApplicationRecord
  belongs_to :school

  has_many :teaching_assignments
  has_many :teachers, through: :teaching_assignments

  has_many :enrollments
  has_many :students, through: :enrollments
end