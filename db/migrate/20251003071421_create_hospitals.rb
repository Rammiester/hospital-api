class CreateHospitals < ActiveRecord::Migration[8.0]
  def change
    create_table :hospitals do |t|
      t.string :name, null: false
      t.text :address, null: false
      t.string :phone, null: false
      t.string :email, null: false

      t.timestamps
    end

    add_index :hospitals, :name, unique: true
  end
end
