# Command-line demo for ARA 4478 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4478"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4478.summary(lang)
puts Ara4478.privacy_note(lang)
puts
puts "== Ideas =="
Ara4478::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4478.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4478.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4478.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4478::Task.new("venue", true), Ara4478::Task.new("cake")]
guests = [Ara4478::Guest.new("Ana", 1, true), Ara4478::Guest.new("Bob", 1)]
moments = [Ara4478::Moment.new("19:00", "arrival"), Ara4478::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4478.tasks_done(tasks)}/#{tasks.size} (#{Ara4478.progress(Ara4478.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4478.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4478.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4478.budget_share(195.5, guests.size)}"
puts Ara4478.retrospective(moments, lang)
puts Ara4478.welcome("Allyson", lang)
