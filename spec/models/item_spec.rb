require 'rails_helper'

RSpec.describe Item, type: :model do
  #ανήκει σε Todo
  it { should belong_to(:todo) }
  
  #έχει όνομα
  it { should validate_presence_of(:name) }
end