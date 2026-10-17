class ImagesController < ApplicationController
    
    def index
        @post = Post.find(params[:post_id])
        @images = @post.images
    end

    def new
        @post = Post.find(params[:post_id])
        @image = Image.new(post: @post)
    end

    #incluir formato
    def create
        @post = Post.find(params[:post_id])
        @image = Image.new(image_params)
        @image.post = @post
        if @image.save
            redirect_to post_path(@post), notice: "Imagen subida exitosamente"
        else
            render :new, status: :unprocessable_entity
        end
    end

    def show
        @image = Image.find(params[:id])
    end

    #extra
    def destroy
        @image = Image.find(params[:id])
        @post = @image.post
        @image.destroy
        redirect_to edit_post_path(@post), notice: "Imagen eliminada exitosamente"
    end

    private

    def image_params
        params.require(:image).permit(:file)
    end
end
