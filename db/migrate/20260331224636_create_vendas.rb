class CreateVendas < ActiveRecord::Migration[8.1]
  def change
    create_table :vendas do |t|
      t.decimal :total

      t.timestamps
    end
  end
end
