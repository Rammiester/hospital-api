class CreateAppointments < ActiveRecord::Migration[8.0]
  def change
    create_table :appointments do |t|
      t.references :patient, null: false, foreign_key: { to_table: :users }
      t.references :doctor, null: false, foreign_key: { to_table: :users }
      t.references :hospital, null: false, foreign_key: true
      t.datetime :appointment_date, null: false
      t.integer :status, null: false, default: 0
      t.text :notes
      t.text :rejection_reason

      t.timestamps
    end

    add_index :appointments, [ :doctor_id, :appointment_date ]
    add_index :appointments, [ :patient_id, :status ]
  end
end
