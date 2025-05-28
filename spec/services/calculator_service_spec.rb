require 'rails_helper'

RSpec.describe CalculatorService do
	context 'when string is empty' do
      it 'returns 0' do
        result = CalculatorService.new.add("")
        expect(result).to eq(0)
      end
    end
end