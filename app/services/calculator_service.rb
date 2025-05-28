class CalculatorService
	def add str
		return 0 if str == ""
		num = []
		str.each_char.with_index do |ch, index|
			unless ("0".."9").include?(ch)
				next
			end
			num << ch.to_i
		end
		num.sum
	end

end