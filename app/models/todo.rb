class Todo < ApplicationRecord
  #to Todo έχει πολλά items. Αν σβηστεί > σβήνονται και τα items.
  has_many :items, dependent: :destroy
  
  validates_presence_of :title, :created_by
end