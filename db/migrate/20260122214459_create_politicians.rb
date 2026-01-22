class CreatePoliticians < ActiveRecord::Migration[8.0]
  def change
    create_table :politicians do |t|
      t.bigint :id
      t.string :slug
      t.string :name
      t.string :party
      t.string :state
      t.string :district
      t.string :office_type
      t.datetime :created_at
      t.datetime :updated_at

      t.timestamps
    end
  end
end
