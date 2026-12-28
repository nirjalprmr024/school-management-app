class Teacher < ApplicationRecord
  belongs_to :user
  belongs_to :school

  has_many :teaching_assignments
  has_many :courses, through: :teaching_assignments
end