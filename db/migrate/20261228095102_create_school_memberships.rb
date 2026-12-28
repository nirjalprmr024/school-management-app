class CreateSchoolMemberships < ActiveRecord::Migration[7.1]
  def change
    create_table :school_memberships do |t|
      t.references :user, null: false, foreign_key: true
      t.references :school, null: false, foreign_key: true
      t.string :role, null: false
      t.string :status, null: false, default: "active"

      t.timestamps
    end

    add_index :school_memberships, [:user_id, :school_id], unique: true
  end
end