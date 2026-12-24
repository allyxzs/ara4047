# Command-line demo for ARA 4047 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4047"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4047.summary(lang)
puts Ara4047.privacy_note(lang)
puts
puts "== Ideas =="
Ara4047::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4047.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4047.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4047.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4047::Task.new("venue", true), Ara4047::Task.new("cake")]
guests = [Ara4047::Guest.new("Ana", 1, true), Ara4047::Guest.new("Bob", 1)]
moments = [Ara4047::Moment.new("19:00", "arrival"), Ara4047::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4047.tasks_done(tasks)}/#{tasks.size} (#{Ara4047.progress(Ara4047.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4047.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4047.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4047.budget_share(195.5, guests.size)}"
puts Ara4047.retrospective(moments, lang)
puts Ara4047.welcome("Allyson", lang)
