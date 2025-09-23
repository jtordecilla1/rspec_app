RSpec.describe Instructions do
  include_context "with recipe"
  subject { Instructions.new(text: "Mix well", recipe: recipe) } 

  it "has text" do
    expect(subject.text).to eq("Mix well")
  end
end