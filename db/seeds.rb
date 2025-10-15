# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
puts "Cleaning database..."
Restaurant.destroy_all

puts "Creating restaurants..."
Restaurant.create!([
  { name: "Epicure", address: "75008 Paris", phone_number: "01 45 00 00 00", category: "french" },
  { name: "Sushi Samba", address: "Tokyo", phone_number: "03 44 00 00 00", category: "japanese" },
  { name: "Pasta Basta", address: "Rome", phone_number: "06 55 00 00 00", category: "italian" },
  { name: "Golden Dragon", address: "Beijing", phone_number: "02 66 00 00 00", category: "chinese" },
  { name: "Le Belge", address: "Brussels", phone_number: "04 77 00 00 00", category: "belgian" }
])
puts "Finished!"
