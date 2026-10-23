class CategoriesController < ApplicationController
    
    def index
        @category = Category.all
    end

    def new
        @category = Category.new
    end

    def create
        @category = Category.new(category_params)
        if @post.save
            redirect_to category_path, notice: "Se creó la categoría exitosamente"
        else
            render :new, status: :unprocessable_entity
        end  
    end

    def show
        @category = Category.find(params[:id])
    end

    def edit
        @category = Category.find(params[:id])
    end

    def update
        @category = Category.find(params[:id])
        if @category.update(category_params)
            redirect to category_path, notice:"Se actualizó la categoría exitosamente"
        else
            render :edit, status: :unprocessable_entity
        end
    end

    def destroy
        @category = Category.find(params[:id])
        @category.destroy
        redirect_to category_path, notice: "Se eliminó la categoría exitosamente"
    end

    private

    def category_params
        params.require(:category).permit(:name)
    end

end
