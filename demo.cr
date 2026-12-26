# Command-line demo for ARA 4391 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4391"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4391.summary(lang)
puts Ara4391.privacy_note(lang)
puts
puts "== Ideas =="
Ara4391::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4391.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4391.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4391.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4391::Task.new("venue", true), Ara4391::Task.new("cake")]
guests = [Ara4391::Guest.new("Ana", 1, true), Ara4391::Guest.new("Bob", 1)]
moments = [Ara4391::Moment.new("19:00", "arrival"), Ara4391::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4391.tasks_done(tasks)}/#{tasks.size} (#{Ara4391.progress(Ara4391.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4391.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4391.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4391.budget_share(195.5, guests.size)}"
puts Ara4391.retrospective(moments, lang)
puts Ara4391.welcome("Allyson", lang)
