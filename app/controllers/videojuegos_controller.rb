class VideojuegosController < ApplicationController
    def index
        @vj = Videojuego.all
        render json: @vj
    end

    def create
        @vj = Videojuego.new(vj_params)
        if @vj.save
            render json: @vj, status: :created
        else
            render json: @vj.errors, status: :unprocessable_entity
        end
    end

    def update
        @vj = Videojuego.find(params[:id])
        if @vj.update(vj_params)
            render json: @vj_params
        else
            render json: @vj.errors, status: :unprocessable_entity
        end
    end

    def destroy
        @vj = Videojuego.find(params[:id])
        if @vj.destroy
            head :ok 
        else
            render json: {error: "Error al eliminar"}, status: :unprocessable_entity
        end
    end

    private

    def vj_params
        params.require(:videojuego).permit(:id, :nombre, :desarrollador, :precio, :genero, :valoracion, :favorito, :jugado)

    end
end
