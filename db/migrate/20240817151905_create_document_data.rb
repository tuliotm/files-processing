class CreateDocumentData < ActiveRecord::Migration[7.2]
  def change
    create_table :document_data do |t|
      t.string :serie
      t.string :nNF
      t.datetime :dhEmi
      t.text :emit
      t.text :dest
      t.text :products
      t.decimal :icms
      t.decimal :ipi
      t.decimal :pis
      t.decimal :cofins
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
