class Enrollment < ApplicationRecord
  belongs_to :student
  belongs_to :course

  add_index :enrollments, [:student_id, :course_id], unique: true
end
