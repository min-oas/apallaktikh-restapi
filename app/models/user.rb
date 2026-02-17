class User < ApplicationRecord
  has_secure_password
  
  #o χρήστης έχει πολλά Todos
  has_many :todos, foreign_key: :created_by
  
  validates_presence_of :name, :email
end