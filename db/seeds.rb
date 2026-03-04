require "csv"

Product.destroy_all
Category.destroy_all

csv_file = Rails.root.join('db/products.csv')
csv_data = File.read(csv_file)

products = CSV.parse(csv_data, headers: true, encoding: 'utf-8')

products.each do |row|
  category = Category.find_or_create_by(name: row['category'])

  Product.create!(
    title: row['name'], 
    description: row['description'],
    price: row['price'],
    stock_quantity: row['stock quantity'], 
    category: category
  )
end

puts "Created #{Category.count} categories."
puts "Created #{Product.count} products."