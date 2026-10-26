module PostsHelper
    def category_name()
        post.category&name || "No contiene categoría"
    end
end
