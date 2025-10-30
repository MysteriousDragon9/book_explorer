# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
require "faraday"
require "json"
require "faker"

def ol_get(path, params = {})
  base = "https://openlibrary.org"
  Faraday.get("#{base}#{path}", params).body
end

def parse_json(body)
  JSON.parse(body)
rescue JSON::ParserError
  nil
end

subjects = %w[fantasy science technology history]
per_page = 50
pages    = 4  # 50 *4= 200 books

puts "Seeding from Open Library..."
book_count = 0

# unknown author
unknown_author = Author.find_or_create_by!(open_library_id: "ANON") { |a| a.name = "Unknown Author" }

subjects.each do |subject|
  (1..pages).each do |page|
    data = parse_json(ol_get("/search.json", { q: "subject:#{subject}", limit: per_page, page: page }))
    next unless data && data["docs"]

    data["docs"].each do |doc|
      work_key = doc["key"] # "/works/OL12345W"
      next unless work_key

      author_keys = doc["author_key"] || []
      author_key  = author_keys.first
      author_name = (doc["author_name"] || []).first

      author =
        if author_key && author_name
          a = Author.find_or_initialize_by(open_library_id: author_key)
          a.name = author_name
          a.save!
          a
        else
          unknown_author
        end

      work_data = parse_json(ol_get("#{work_key}.json"))
      description =
        case work_data&.dig("description")
        when String then work_data["description"]
        when Hash then work_data["description"]["value"]
        else nil
        end

      title = doc["title"] || work_data&.dig("title") || "Untitled"
      cover_i = doc["cover_i"]
      first_publish_year = doc["first_publish_year"]

      book = Book.find_or_initialize_by(open_library_work_id: work_key)
      book.title = title
      book.description = description
      book.cover_id = cover_i
      book.first_publish_year = first_publish_year
      book.author = author
      book.save!

      rand(1..2).times do
        book.reviews.create!(
          rating: rand(3..5),
          body: Faker::Lorem.sentence(word_count: 12)
        )
      end

      book_count += 1
    end
    puts "Processed subject=#{subject} page=#{page}"
  end
end

puts "Done. Authors=#{Author.count} Books=#{Book.count} Reviews=#{Review.count} (new/updated=#{book_count})"
