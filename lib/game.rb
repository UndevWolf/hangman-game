class Game
  attr_accessor :player

  def initialize
    @player = Player.new
    @letters = ('A'..'Z').to_a
    @stats = []
    menu
  end

  def menu
    case display_menu
    when '1' then start_game
    when '2' then puts 'Loading game...'
    when '3' then puts 'Goodbye!'
    else
      system 'clear'
      puts 'Invalid option. Try again.'
      menu
    end
  end

  def display_menu
    system 'clear'
    puts 'Welcome to Hangman!'
    puts '1. Start a new game'
    puts '2. Load a saved game'
    puts '3. Exit'
    gets.chomp
  end

  def start_game
    word = random_word
    blanked_word = []
    (1..word.length).each { blanked_word << '_' }
    @stats = [word, blanked_word, @player.guesses]
    game_round(@stats)
  end

  def game_round(stats)
    display(stats[1].join(' '))
    guess = @player.guess(@letters)
    reveal(guess, stats)
  end

  def display(blanked_word)
    system 'clear'
    puts blanked_word
    puts "\nAvailable letters: \n"
    puts @letters.join(' ')
    puts "\nGuesses remaining: #{@stats[2]}\n"
    puts "\nEnter a letter: "
  end

  def reveal(guess, stats)
    @letters[@letters.index(guess)] = '_'
    if stats[0].include? guess
      stats[0].split('').each_with_index do |letter, index|
        stats[1][index] = letter if letter == guess
      end
    else
      stats[2] -= 1
    end

    game_round(stats) while @stats[2] != 0
    menu
  end

  def random_word
    arrayed = []
    File.open('word.txt').each do |line|
      arrayed << line if line.length > 5 && line.length < 12
    end
    arrayed.sample.chop.upcase
  end
end
