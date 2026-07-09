class Game
  def initialize
    menu
  end

  def menu
    puts 'Welcome to Hangman!
    1: Start Game
    2: Load Game

    Enter: '
    @word = random_word
  end

  def random_word
    arrayed = []
    File.open('word.txt').each do |line|
      arrayed << line if line.length > 5 && line.length < 12
    end
    arrayed.sample.chop
  end
end
