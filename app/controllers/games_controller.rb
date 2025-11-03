require "open-uri"
require "json"
require "uri"

class GamesController < ApplicationController
  def new
    @letters = generate_grid(10)
  end

  def score
    @letters = params[:letters].to_s.split
    @word    = params[:word].to_s.strip.upcase

    if !in_grid?(@word, @letters)
      @message = "Not in the grid"
    elsif !english_word?(@word)
      @message = "Not an English word"
    else
      @message = "Well done!"
    end
  end

  private

  def generate_grid(size)
    Array.new(size) { ("A".."Z").to_a.sample }
  end

  def in_grid?(word, letters)
    word.chars.all? { |ch| word.count(ch) <= letters.count(ch) }
  end

  def english_word?(word)
    normalized = word.to_s.strip.downcase
    return false if normalized.empty?

    url = "https://dictionary.lewagon.com/#{normalized}"
    json = URI.open(url).read
    data = JSON.parse(json)
    data["found"]
  end

end
