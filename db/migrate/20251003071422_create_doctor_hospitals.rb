class CreateDoctorHospitals < ActiveRecord::Migration[8.0]
  def change
    create_table :doctor_hospitals do |t|
      t.references :doctor, null: false, foreign_key: { to_table: :users }
      t.references :hospital, null: false, foreign_key: true

      t.timestamps
    end

    add_index :doctor_hospitals, [ :doctor_id, :hospital_id ], unique: true
  end
end
