require "application_system_test_case"

class QuestionsTest < ApplicationSystemTestCase

  test "visiting /ask renders the form" do
    visit ask_url
    assert_selector "p", text: "Ask your coach anything"
  end

  test "saying Hello yields a grumpy response from the coach" do
    visit ask_url
    fill_in "question", with: "Hello"
    click_on "Ask"

    assert_text "I don't care, get dressed and go to work!"
  end

  test "saying How are you? yields a grumpy repsonse from the coach" do
    visit ask_url
    fill_in "question", with: "How are you?"
    click_on "Ask"

    assert_text "Silly question, get dressed and go to work!"
  end

  test "saying I am going to work yields a positive response from the coach" do
    visit ask_url
    fill_in "question", with: "I am going to work"
    click_on "Ask"

    assert_text "Great!"
  end

  test "visiting /answer and clicking on link leads to /ask" do
    visit answer_url
    take_screenshot
    click_on "Ask another question"
    take_screenshot
    assert_text "Ask your coach anything"
  end
end
