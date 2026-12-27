# Command-line demo for ARA 5299 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5299"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5299.summary(lang)
puts Ara5299.privacy_note(lang)
puts
puts "== Ideas =="
Ara5299::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5299.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5299.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5299.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5299::Task.new("venue", true), Ara5299::Task.new("cake")]
guests = [Ara5299::Guest.new("Ana", 1, true), Ara5299::Guest.new("Bob", 1)]
moments = [Ara5299::Moment.new("19:00", "arrival"), Ara5299::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5299.tasks_done(tasks)}/#{tasks.size} (#{Ara5299.progress(Ara5299.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5299.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5299.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5299.budget_share(195.5, guests.size)}"
puts Ara5299.retrospective(moments, lang)
puts Ara5299.welcome("Allyson", lang)
