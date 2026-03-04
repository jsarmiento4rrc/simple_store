# This will ensure the database is clean before we add new fake data
Product.destroy_all

# Generate 676 fake products
676.times do
  Product.create(
    title: Faker::Commerce.product_name,
    description: Faker::Lorem.sentence(word_count: 10),
    price: Faker::Commerce.price,
    stock_quantity: Faker::Number.between(from: 1, to: 100)
  )
end

puts "Created #{Product.count} products."