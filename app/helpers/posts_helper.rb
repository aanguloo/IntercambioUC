module PostsHelper
    def category_name(post)
        post.category&.name || "No contiene categoría"
    end
end
