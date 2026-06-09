# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# We cannot have superflus printers in the db.
Printer.destroy_all

Printer.create!(name: "Stratasys")
Printer.create!(name: "Bambu Labs")
Printer.create!(name: "Elegoo")

unless (author = User.find_by(name: "Harley Peterson"))
  User.create!(id: 1,
               name: "Harley Peterson",
               created_at: "2026-03-25 04:02:26.944793000 +0000",
               updated_at: "2026-03-25 04:02:26.944793000 +0000",
               email_address: "pet05059@umn.edu",
               google_id: "116806425355346955421",
               email_verified: true,
               locale: nil,
               given_name: "Harley",
               family_name: "Peterson",
               privileged: true)
end
