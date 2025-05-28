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

      it 'raise error when contail ; in last' do
        begin
          CalculatorService.new.add("100,45,2;\n;")
        rescue Exception => e
          expect(e.message).to include("Input String Invalid")
        end
      end
    end

    context 'when string contains negative number' do 
      it 'raise error when negative number is present' do
        begin
          CalculatorService.new.add("100,45,-2")
        rescue Exception => e
          expect(e.message).to include("-2")
        end
      end

      it 'raise error when 2 digit negative number present in last' do
        begin
          CalculatorService.new.add("100,-2,-45")
        rescue Exception => e
          expect(e.message).to include("-2")
          expect(e.message).to include("-45")
        end
      end
    end

    context 'when string has numbers greater than 1000' do 
      it 'returns 6' do
        result = CalculatorService.new.add("1,2, 1000, 3")
        expect(result).to eq(6)
      end

      it 'returns 134' do
        result = CalculatorService.new.add("1, 2, 31, 1000, 1002, 100")
        expect(result).to eq(134)
      end
    end


  end

end