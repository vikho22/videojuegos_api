class AddGeneroToVideojuego < ActiveRecord::Migration[8.0]
  def change
    add_column :videojuegos, :genero, :string
  end
end
