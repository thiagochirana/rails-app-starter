class CreateUsers < ActiveRecord::Migration[8.0]
  def change
    create_table :users do |t|
      t.string :name, null: false
      t.string :whatsapp_number, null: false
      t.string :document_number
      t.string :document_type
      t.string :phone_number

      t.string :email, null: false
      t.string :password_digest, null: false
      t.string :role, default: 'user'
      t.datetime :discarded_at
      t.datetime :last_login

      t.timestamps
    end
    add_index :users, :email, unique: true
    add_index :users, :whatsapp_number, unique: true
  end
end
