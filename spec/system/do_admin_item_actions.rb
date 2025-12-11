require "rails_helper"
require "system/login_helper"

RSpec.configure do |config|
  config.include LoginHelper
end

RSpec.describe "Item system", type: :system do
  # let!(:chair) { FactoryBot.create(:chair) }

  before do
    just_create_a_user
    FactoryBot.create(:minst)
  end

  after do
    clean_up
    # Pointless comment
  end

  context "Log in", js: true do
    it "enables me to log in and create an item" do
      Capybara.current_session.current_window.resize_to(1400, 1400)
      visit "/"
      click_on "Admin"
      fill_in "Email", with: "joe_tester@cuthberts.org"
      fill_in "Password", with: "fishcakes"
      click_on "Log in"
      expect(page).to have_content("Signed in successfully.")
      click_on "New Item"
      fill_in "Number", with: "9999"
      fill_in "Standard", with: "802.1zz"
      fill_in "Clause", with: "1.2"
      fill_in "Subject", with: "A test item"
      fill_in "Date", with: "30/04/2023"
      click_button "Create Item"
      sleep 4
      expect(page).to have_content("Item successfully added") # Item successfully added!
    end
  end

  context "Even without a chair" do
    it "enables me to create a new item" do
      visit "/items"
      click_on "New Item"
      fill_in "Number", with: "9999"
      fill_in "Standard", with: "802.1zz"
      fill_in "Clause", with: "1.2"
      fill_in "Subject", with: "A test item"
      fill_in "Date", with: "30/04/2023"
      click_button "Create Item"
      sleep 4
      expect(page).to have_content("Item successfully added") # Item successfully added!
    end

    it "allows me to create a minute for an existing item" do
      myitem = FactoryBot.create(:item)
      mymeeting = FactoryBot.create(:meeting)
      visit "/items/#{myitem.id}"
      click_on "New Minute"
      # fill_in "Date", with: Date.today
      fill_in "Text", with: "This is the text of a minute."
      # fill_in "Status", with: "Published"
      click_button "Create Minute"

      expect(page).to have_text("Minute successfully added")
    end
  end
end
