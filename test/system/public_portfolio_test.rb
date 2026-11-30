require "application_system_test_case"

class PublicPortfolioNavigationTest < ApplicationSystemTestCase
  test "a mobile visitor can open the résumé and switch to English" do
    visit root_path(locale: "pt-br")
    assert_selector "h1", text: "Engenheiro de Software Sênior"

    within("nav[aria-label='Navegação principal']") do
      find("summary", text: "Menu").click
      click_link "Currículo", exact: true
    end

    assert_current_path resume_path(locale: "pt-br")
    assert_button "Imprimir ou salvar em PDF"

    click_link "English", exact: true

    assert_current_path resume_path
    assert_selector "html[lang=en]"
    assert_button "Print or save as PDF"
  end
end
