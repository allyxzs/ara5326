# Command-line demo for ARA 5326 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5326"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5326.summary(lang)
puts Ara5326.privacy_note(lang)
puts
puts "== Ideas =="
Ara5326::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5326.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5326.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5326.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5326::Task.new("venue", true), Ara5326::Task.new("cake")]
guests = [Ara5326::Guest.new("Ana", 1, true), Ara5326::Guest.new("Bob", 1)]
moments = [Ara5326::Moment.new("19:00", "arrival"), Ara5326::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5326.tasks_done(tasks)}/#{tasks.size} (#{Ara5326.progress(Ara5326.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5326.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5326.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5326.budget_share(195.5, guests.size)}"
puts Ara5326.retrospective(moments, lang)
puts Ara5326.welcome("Allyson", lang)
