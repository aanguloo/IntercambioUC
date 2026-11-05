class WishlistsController < ApplicationController
    before_action :authenticate_credential!
    before_action :set_wishlist
    before_action :set_categories

    def edit
        build_blank_wishlist_items
    end

    def update
        if @wishlist.update(wishlist_params)
            redirect_to edit_wishlist_path, notice: "Lista de deseos actualizada exitosamente."
        else
            build_blank_wishlist_items
            render :edit, status: :unprocessable_entity
        end
    end

    private

    def set_wishlist
        @wishlist = current_user.wishlist || current_user.build_wishlist
    end

    def set_categories
        @categories = Category.all
    end

    def build_blank_wishlist_items
        @wishlist.wishlist_items.build
    end

    def wishlist_params
        params.require(:wishlist).permit(wishlist_items_attributes: [:id, :name, :note, :category_id, :_destroy])
    end
end
