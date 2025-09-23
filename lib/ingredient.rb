class Ingredient
  attr_reader :id, :recipe

  def initialize(params)
    @id = params.fetch(:id)
    @recipe = params.fetch(:recipe)
  end
end