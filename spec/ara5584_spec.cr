require "spec"
require "../src/ara5584"

describe Ara5584 do
  it "identifies itself in three languages" do
    Ara5584.summary("en").should contain("ARA 5584")
    Ara5584.summary("pt").should contain("ARA 5584")
    Ara5584.summary("es").should contain("ARA 5584")
  end

  it "has ideas in EN, PT and ES" do
    Ara5584::IDEAS.size.should eq(4)
    Ara5584::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara5584.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5584::Task.new("a", true), Ara5584::Task.new("b")]
    Ara5584.tasks_done(tasks).should eq(1)
    guests = [Ara5584::Guest.new("Ana", 1, true), Ara5584::Guest.new("Bob", 2)]
    Ara5584.confirmed_count(guests).should eq(1)
    Ara5584.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara5584.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5584::Moment.new("20:00", "toast"), Ara5584::Moment.new("19:00", "arrival")]
    Ara5584.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara5584.search_ideas("", "en").size.should eq(4)
    Ara5584.privacy_note("en").should contain("device")
    Ara5584.privacy_note("pt").should contain("aparelho")
    Ara5584.privacy_note("es").should contain("dispositivo")
  end
end
