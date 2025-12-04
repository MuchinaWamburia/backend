class CreateBabyLogs < ActiveRecord::Migration[8.1]
  def change
    create_table :baby_logs do |t|
      t.string :log_type
      t.datetime :time
      t.text :notes

      t.timestamps
    end
  end
end
