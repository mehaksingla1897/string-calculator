class CalculatorService
	def add str
		return 0 if str == ""
		num_arr = []
		positive_num = []
		last_ch_index = 0
		str.each_char.with_index do |ch, index|
			unless ("0".."9").include?(ch)
				num_arr << combine_string_arr_into_num(positive_num) if positive_num.present?
				positive_num = []
				next
			end
			positive_num << ch.to_i
			last_ch_index = index
		end
		raise "Input String Invalid" if last_ch_index != str.length - 1
		num_arr << combine_string_arr_into_num(positive_num) if positive_num.present?
		num_arr.sum
	end

	def combine_string_arr_into_num str_arr
    number = 0
    str_arr.reverse.each_with_index do |num, index|
      number = number + (num.to_i * (10 ** index))
    end
    number
  end

end