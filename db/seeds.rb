# Supprimer les enregistrements existants
Value.delete_all
Image.delete_all
Theme.delete_all
User.delete_all

# Réinitialiser les séquences (si gem activée)
if defined?(ActiveRecord::Base.connection.reset_pk_sequence!)
  %w[values images themes users].each do |table_name|
    ActiveRecord::Base.connection.reset_pk_sequence!(table_name)
  end
end

# ✅ Création des thèmes
themes = Theme.create!([
  { name: "No theme" },
  { name: "Which Renoir artwork best represents his style?" },
  { name: "Which Picasso artwork best represents his style?" },
  { name: "Which Matisse artwork best represents his style?" }
])

# ✅ Images pour le thème Renoir (id: 2)
# Supposons que les fichiers coupe1 à coupe5.jpg existent dans app/assets/images/pictures/
(1..5).each do |i|
  Image.create!(
    name: "Coupe #{i}",
    file: "pictures/coupe#{i}.jpg",
    theme_id: themes[1].id,
    ave_value: 0.0
  )
end

# ✅ Images pour le thème Picasso (id: 3)
(1..2).each do |i|
  Image.create!(
    name: "Cheveux #{i}",
    file: "pictures/cheveux#{i}.jpg",
    theme_id: themes[2].id,
    ave_value: 0.0
  )
end

# ✅ Utilisateur test
User.create!(
  name: "Example User",
  email: "example@rails.org",
  password: "222222",
  password_confirmation: "222222"
)
