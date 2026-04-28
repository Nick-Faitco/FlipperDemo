class CreateFlipperAudits < ActiveRecord::Migration[7.1]
  def change
    create_table :flipper_audits do |t|
      t.string :feature_key
      t.string :gate_key
      t.string :old_value
      t.string :new_value
      t.integer :user_id
      t.datetime :audited_at

      t.timestamps
    end
  end
end
