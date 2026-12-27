# Command-line demo for ARA 5435 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5435"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5435.summary(lang)
puts Ara5435.privacy_note(lang)
puts
puts "== Ideas =="
Ara5435::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5435.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5435.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5435.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5435::Task.new("venue", true), Ara5435::Task.new("cake")]
guests = [Ara5435::Guest.new("Ana", 1, true), Ara5435::Guest.new("Bob", 1)]
moments = [Ara5435::Moment.new("19:00", "arrival"), Ara5435::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5435.tasks_done(tasks)}/#{tasks.size} (#{Ara5435.progress(Ara5435.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5435.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5435.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5435.budget_share(195.5, guests.size)}"
puts Ara5435.retrospective(moments, lang)
puts Ara5435.welcome("Allyson", lang)
