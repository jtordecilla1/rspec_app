RSpec.shared_context "with recipe" do
  let(:recipe_name) { "Pasta" }
  let(:recipe) { Recipe.new(id: 1, name: recipe_name) }
end