class CreateParents < ActiveRecord::Migration[7.1]
  def change
    create_table :parents do |t|
      t.references :user, null: false, foreign_key: true
      t.references :school, null: false, foreign_key: true

      t.timestamps
    end

    add_index :parents, [:user_id, :school_id], unique: true
  end
end