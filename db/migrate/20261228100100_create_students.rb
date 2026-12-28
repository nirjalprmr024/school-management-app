class CreateStudents < ActiveRecord::Migration[7.1]
  def change
    create_table :students do |t|
      t.date :date_of_birth

      t.references :user, null: false, foreign_key: true
      t.references :school, null: false, foreign_key: true

      t.timestamps
    end

    add_index :students, [:user_id, :school_id], unique: true
  end
end