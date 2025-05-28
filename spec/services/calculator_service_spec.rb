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

      it 'returns 134' do
        result = CalculatorService.new.add("1, 2, 31, 100")
        expect(result).to eq(134)
      end
    end

    context 'when string does not contain number in last' do 
      it 'raise error when contail ; in last' do
        begin
          CalculatorService.new.add("100,45,2;")
        rescue Exception => e
          expect(e.message).to include("Input String Invalid")
        end
      end
    end

    context 'when string contains negative number' do 
      it 'raise error when contail ; in last' do
        begin
          CalculatorService.new.add("100,45,-2")
        rescue Exception => e
          expect(e.message).to include("-2")
        end
      end
    end


  end

end