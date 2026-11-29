# frozen_string_literal: true

require 'rails_helper'

RSpec.describe Gotx::GameCommands do
  describe '.search_results' do
    subject { described_class.search_results('grandia') }

    before { allow(Scrapers::ScreenscraperSearch).to receive(:call).with({ 'name' => 'grandia' }).and_return(results) }

    context 'when games are found' do
      let(:results) do
        [
          { screenscraper_id: '19289', title: 'Grandia', system: 'Playstation', year: '1997' },
          { screenscraper_id: '13513', title: 'Grandia (Saturn)', system: nil, year: nil }
        ]
      end

      it 'lists each game with its ID and link' do
        expect(subject).to eq(<<~RESPONSE)
          **ScreenScraper results for grandia:**
          Grandia (Playstation, 1997) - ID **19289** <https://screenscraper.fr/gameinfos.php?gameid=19289>
          Grandia (Saturn) - ID **13513** <https://screenscraper.fr/gameinfos.php?gameid=13513>
        RESPONSE
      end
    end

    context 'when no games are found' do
      let(:results) { [] }

      it 'returns the not found message' do
        expect(subject).to eq('No ScreenScraper games found for grandia.')
      end
    end

    context 'when a system is given' do
      subject { described_class.search_results('grandia', 57) }

      let(:results) { [] }

      before { allow(Scrapers::ScreenscraperSearch).to receive(:call).with({ 'name' => 'grandia', 'system' => 57 }).and_return(results) }

      it 'passes the system to the search' do
        subject
        expect(Scrapers::ScreenscraperSearch).to have_received(:call).with({ 'name' => 'grandia', 'system' => 57 })
      end
    end
  end

  describe '.completion_message' do
    let(:user) { create(:user, earned_points: 3) }
    let(:nomination) { create(:nomination, :rpg, :winner) }

    it 'uses the base message by default' do
      expect(described_class.completion_message(nomination, user)).to include('awarded 1 point!')
    end

    it 'uses the 100% message when achievements are recorded' do
      expect(described_class.completion_message(nomination, user, achievements: true))
        .to include('with 100% achievements and been awarded 3 points! They have earned 3.0 total points')
    end
  end

  describe '.rpg_achievements_message' do
    let(:user) { create(:user) }
    let(:member) { double(mention: '@member') }

    it 'reports when the member has no current RPGotQ completion' do
      expect(described_class.rpg_achievements_message(user, member)).to include("hasn't completed")
    end

    it 'flags the current RPGotQ completion' do
      completion = create(:completion, user:, nomination: create(:nomination, :rpg, :winner))
      user.update!(earned_points: 1)
      expect(described_class.rpg_achievements_message(user, member))
        .to eq('@member has earned 100% achievements on ' \
               "#{completion.game.preferred_name} and been awarded 2 bonus points! They have earned 3.0 total points from GotX.")
      expect(completion.reload.rpg_achievements).to be(true)
    end

    it 'reports when already flagged' do
      create(:completion, user:, nomination: create(:nomination, :rpg, :winner)).update!(rpg_achievements: true)
      expect(described_class.rpg_achievements_message(user, member)).to include('already has 100%')
    end

    it 'ignores past RPGotQ completions' do
      past = create(:theme, :rpg, creation_date: Date.current.last_quarter.beginning_of_quarter)
      create(:completion, user:, nomination: create(:nomination, :rpg, :winner, theme: past))
      expect(described_class.rpg_achievements_message(user, member)).to include("hasn't completed")
    end
  end
end
