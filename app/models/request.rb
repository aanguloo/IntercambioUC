class Request < ApplicationRecord
    #belongs_to :user
    #belongs_to :Publicacion
    validates :mensaje, presence: true

    
        
end
