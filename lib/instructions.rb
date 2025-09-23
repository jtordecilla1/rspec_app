class Instructions
  attr_reader :text, :recipe

  def initialize(text:, recipe:)
    @text = text
    @recipe = recipe
  end
end