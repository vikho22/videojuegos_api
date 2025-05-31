class CreateVideojuegos < ActiveRecord::Migration[8.0]
  def change
    create_table :videojuegos do |t|
      t.string :nombre
      t.string :desarrollador
      t.float :precio
      t.integer :valoracion
      t.boolean :favorito

      t.timestamps
    end
  end
end
