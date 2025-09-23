require "rails_helper"
require_relative "./shared_examples/to_url.rb"
require_relative "./shared_examples/has_id.rb"
require_relative "./shared_contexts/with_recipe.rb"

RSpec.describe Recipe do
  subject(:test_recipe) { Recipe.new(id: 1, name: "Test Recipe") }

  include_context "with recipe"

  it_behaves_like "an object with an id", Recipe
  it_behaves_like "an object with an url"

  it "has the expected name" do
    expect(recipe.name).to eq("Pasta")
  end
end
