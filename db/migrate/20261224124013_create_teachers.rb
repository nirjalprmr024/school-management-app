class CreateTeachers < ActiveRecord::Migration[7.1]
  def change
    create_table :teachers do |t|
      t.string :name
      t.string :email
      t.string :specialization
      t.string :string
      t.string :admin
      t.string :references

      t.timestamps
    end
  end
end
