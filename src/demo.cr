# Command-line demo for ARA 5584 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5584"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5584.summary(lang)
puts Ara5584.privacy_note(lang)
puts
puts "== Ideas =="
Ara5584::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5584.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5584.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5584.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5584::Task.new("venue", true), Ara5584::Task.new("cake")]
guests = [Ara5584::Guest.new("Ana", 1, true), Ara5584::Guest.new("Bob", 1)]
moments = [Ara5584::Moment.new("19:00", "arrival"), Ara5584::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5584.tasks_done(tasks)}/#{tasks.size} (#{Ara5584.progress(Ara5584.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5584.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5584.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5584.budget_share(195.5, guests.size)}"
puts Ara5584.retrospective(moments, lang)
puts Ara5584.welcome("Allyson", lang)
