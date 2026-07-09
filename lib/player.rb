class Player
  attr_accessor :guesses

  def initialize
    @guesses = 7
  end

  def turn
    0
  end

  def save
    puts 'asdsd'
  end

  def guess(letters)
    guess = gets.chomp.upcase until letters.include? guess
    puts guess
    guess
  end
end
