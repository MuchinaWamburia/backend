class CreateAppointments < ActiveRecord::Migration[8.1]
  def change
    create_table :appointments do |t|
      t.string :title
      t.date :date
      t.string :time
      t.text :notes

      t.timestamps
    end
  end
end
