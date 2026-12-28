# Command-line demo for ARA 5556 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5556"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5556.summary(lang)
puts Ara5556.privacy_note(lang)
puts
puts "== Ideas =="
Ara5556::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5556.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5556.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5556.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5556::Task.new("venue", true), Ara5556::Task.new("cake")]
guests = [Ara5556::Guest.new("Ana", 1, true), Ara5556::Guest.new("Bob", 1)]
moments = [Ara5556::Moment.new("19:00", "arrival"), Ara5556::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5556.tasks_done(tasks)}/#{tasks.size} (#{Ara5556.progress(Ara5556.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5556.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5556.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5556.budget_share(195.5, guests.size)}"
puts Ara5556.retrospective(moments, lang)
puts Ara5556.welcome("Allyson", lang)
