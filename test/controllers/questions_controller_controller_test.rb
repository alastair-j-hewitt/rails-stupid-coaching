require 'test_helper'

class QuestionsControllerControllerTest < ActionDispatch::IntegrationTest
  test 'the answer links back to the question form' do
    get answer_url, params: { question: 'Ready?' }
    assert_response :success
    assert_select 'a[href=?]', ask_path
  end

  test 'the question form has a named text input' do
    get ask_url
    assert_response :success
    assert_select 'input[type=text][name=question]'
  end

  test 'the question form includes a submission control' do
    get ask_url
    assert_response :success
    assert_select 'input[type=submit]'
  end

  test 'a blank submission renders a reply' do
    get answer_url, params: { question: '' }
    assert_response :success
    assert_includes response.body, 'get dressed and go to work!'
  end
end
