class Parent < ApplicationRecord
  belongs_to :user
  belongs_to :school

  has_many :parent_students
  has_many :students, through: :parent_students
end