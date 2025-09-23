require 'rails_helper'

RSpec.describe Dog do
  # subject { Dog.new }
  describe '#bark' do
    it 'returns "Woof!"' do
      expect(subject.bark).to eq("Woof!")
    end
  end

  describe "#hungry?" do
    context "when hunger_level is more than 5" do
      subject { described_class.new(hunger_level: 7) }
      it "returns true" do
        expect(subject.hungry?).to be true
      end
    end

    context "when hunger_level is 5 or less" do
      subject { described_class.new(hunger_level: 5) }
      it "returns false" do
        expect(subject.hungry?).to be false
      end
    end
  end

  describe "#feed" do
    context "when the dog is hungry" do
      subject { described_class.new(hunger_level: 7) } 
      it "is no longer hungry" do
        subject.feed()
        expect(subject.hungry?).to be false
      end
    end
  end
  
end
