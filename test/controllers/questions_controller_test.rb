require 'test_helper'

class QuestionsControllerTest < ActionDispatch::IntegrationTest
  test 'ask renders the question form' do
    get ask_url
    assert_response :success
    assert_select 'form[action=?]', answer_path
  end

  test 'a question receives the question reply' do
    get answer_url, params: { question: 'Why?' }
    assert_response :success
    assert_includes response.body, 'Silly question'
  end

  test 'a statement receives the work reminder' do
    get answer_url, params: { question: 'Hello' }
    assert_response :success
    assert_includes response.body, 'get dressed and go to work!'
  end

  test 'a commitment to work receives encouragement' do
    get answer_url, params: { question: 'I am going to work' }
    assert_response :success
    assert_includes response.body, 'Great!'
  end
end
