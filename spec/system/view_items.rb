require "rails_helper"
require "system/login_helper"

RSpec.configure do |config|
  config.include LoginHelper
end

RSpec.describe "Item system", type: :system do
  # let!(:chair) { FactoryBot.create(:chair) }
  let!(:item1) { FactoryBot.create(:item) }
  let!(:item2) { FactoryBot.create(:item) }

  before do
    # log_in_as_admin
    FactoryBot.create(:minst)
  end

  after do
    clean_up
    # Pointless comment
  end

  context "Without logging in" do
    it "enables me to view the item list" do
      visit "/items"
      expect(page).to have_content("#{item1.number}") # the item number in a button
      expect(page).to have_content("#{item2.number}") # the item number in a button
    end

    it "enables me to select and view the second item" do
      visit "/items"
      click_on "#{item2.number}"
      expect(page).to have_content("Minutes for #{item2.number}") # Minutes for 0392
      expect(page).to have_content("Date: #{item2.date}") # Date: 2025-11-23
    end
  end
end
