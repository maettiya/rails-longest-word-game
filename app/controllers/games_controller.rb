require 'uri'
require 'open-uri'
require 'json'

class GamesController < ApplicationController
  def new
    @letters = ('A'..'Z').to_a.sample(10)
    @start_time = Time.now
  end

  def score
      url = "https://dictionary.lewagon.com/#{params[:word]}"
      word_serialized = URI.open(url).read
      api_response = JSON.parse(word_serialized)

      @start_time = Time.parse(params[:start_time])
      @end_time = Time.now
      @time_taken = @end_time - @start_time

    @word = params[:word].upcase.chars
    @letters = params[:letters].split

    @word_count = @word.tally
    @grid_count = @letters.tally

    @in_grid = @word_count.all? { |letter, count| (@grid_count[letter] || 0) >= count }

    if !@in_grid
      @message = "#{@word.join('')} cannot be built from #{@letters.join}"
      @score = 0
    elsif !api_response["found"]
      @message = "#{@word.join('')} is not an English word!"
      @score = 0
    else
      @message = "Well done!"
      @score = (@word.length * 50 / @time_taken).to_i
    end
  end
end
