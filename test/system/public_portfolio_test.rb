require "application_system_test_case"

class PublicPortfolioNavigationTest < ApplicationSystemTestCase
  test "the mobile navigation fits a 320 pixel viewport" do
    visit root_path
    page.execute_script <<~JS
      const frame = document.createElement('iframe');
      frame.title = 'Narrow portfolio viewport';
      frame.width = '320';
      frame.src = window.location.href;
      document.body.append(frame);
    JS

    within_frame find("iframe[title='Narrow portfolio viewport']") do
      within("nav[aria-label='Main navigation']") do
        assert_selector "summary", text: "Menu"
        assert_link "Português", exact: true
      end

      assert_equal 320, page.evaluate_script("window.innerWidth")
      assert_operator page.evaluate_script("document.documentElement.scrollWidth"), :<=,
        page.evaluate_script("document.documentElement.clientWidth")
    end
  end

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
