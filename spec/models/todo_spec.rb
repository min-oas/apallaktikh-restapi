require 'rails_helper'

RSpec.describe Todo, type: :model do
  # το Todo να έχει πολλά items
  it { should have_many(:items).dependent(:destroy) }
  
  # έχει τίτλο και δημιουργό
  it { should validate_presence_of(:title) }
  it { should validate_presence_of(:created_by) }
end