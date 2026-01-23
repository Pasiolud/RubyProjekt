
admin = User.find_or_create_by!(email: "admin") do |u|
  u.name = "admin"
  u.password = "admin"
  u.is_admin = true
  u.balance = 500.0
end
adam = User.find_or_create_by!(email: "adam") do |u|
  u.name = "Adam"
  u.password = "123"
  u.is_admin = false
  u.balance = 100.0
end

tomek = User.find_or_create_by!(email: "tomek") do |u|
  u.name = "Tomek"
  u.password = "123"
  u.is_admin = false
  u.balance = 100.0
end
Group.find_or_create_by!(name: "grupaAdama") do |g|
  g.creator = adam
  g.users << adam
end
Group.find_or_create_by!(name: "grupaTomka") do |g|
  g.creator = tomek
  g.users << tomek
end
ubisoft = Publisher.find_or_create_by!(name: "Ubisoft")
ea = Publisher.find_or_create_by!(name: "EA")
from_software = Publisher.find_or_create_by!(name: "FromSoftware")
ac2 = Game.find_or_create_by!(title: "Assassin's Creed 2") do |g|
  g.publisher = ubisoft
  g.price = 49.99
  g.release_date = "2009-11-17"
end
fifa = Game.find_or_create_by!(title: "FIFA 2025") do |g|
  g.publisher = ea
  g.price = 249.00
  g.release_date = "2024-09-27"
end
elden = Game.find_or_create_by!(title: "Elden Ring") do |g|
  g.publisher = from_software
  g.price = 199.00
  g.release_date = "2022-02-25"
end
Item.find_or_create_by!(name: "skin-czarny", game: ac2) do |i|
  i.price = 15.00
end
Item.find_or_create_by!(name: "karta zlota cristiano ronaldo", game: fifa) do |i|
  i.price = 99.99
end

Item.find_or_create_by!(name: "Miecz upadłego", game: elden) do |i|
  i.price = 25.50
end
Review.find_or_create_by!(content: "Super gra, klasyk!", rating: 5, user: adam, game: ac2)
Review.find_or_create_by!(content: "Fajna fabuła.", rating: 4, user: tomek, game: ac2)
Review.find_or_create_by!(content: "Znowu to samo, ale gra się spoko.", rating: 3, user: adam, game: fifa)
Review.find_or_create_by!(content: "Najlepsza do gry ze znajomymi.", rating: 5, user: admin, game: fifa)
Review.find_or_create_by!(content: "Zbyt trudna dla mnie...", rating: 2, user: tomek, game: elden)
Review.find_or_create_by!(content: "Arcydzieło!", rating: 5, user: admin, game: elden)
puts "Seedowanie zakonczone pomyślnie!"
puts "Admin: admin / admin"
puts "Użytkownicy: adam / 123, tomek / 123"
puts "Dodano gierki: Assassin's Creed 2, FIFA 2025, Elden Ring"
