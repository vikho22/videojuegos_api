class AddJugadoToVideojuego < ActiveRecord::Migration[8.0]
  def change
    add_column :videojuegos, :jugado, :boolean
  end
end
