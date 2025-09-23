require "rails_helper"
require_relative "./shared_contexts/with_recipe.rb"

RSpec.describe Ingredient do
  include_context "with recipe"

  subject { Ingredient.new(id: 1, recipe: recipe) }

  it "has an id" do
    expect(subject.id).to eq(1)
  end

  it "has a recipe with a name" do
    expect(subject.recipe.name).to eq("Pasta")
  end
end
