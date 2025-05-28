require 'rails_helper'

RSpec.describe CalculatorService do

  describe "#add" do

	 context 'when string is empty' do
      it 'returns 0' do
        result = CalculatorService.new.add("")
        expect(result).to eq(0)
      end
    end

    context 'when string has numbers' do 
      it 'returns 3' do
        result = CalculatorService.new.add("1,2")
        expect(result).to eq(3)
      end

      it 'returns 34' do
        result = CalculatorService.new.add("1, 2, 31")
        expect(result).to eq(34)
      end
    end
  end

end