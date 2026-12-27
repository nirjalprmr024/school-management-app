# Teacher model stores teacher information.
# Each teacher belongs to one admin.
# A teacher can teach multiple courses through teaching assignments.
class Teacher < ApplicationRecord
  belongs_to :admin
end
