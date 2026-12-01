require_relative "./helper"

class TestExampleSuffix < Minitest::Test
  include Linguist

  BlobStub = Struct.new(:name)

  def test_extension_strategy_detects_wrapped_extension
    blob = BlobStub.new("README.md.example")

    assert_equal [Language["Markdown"]], Strategy::Extension.call(blob, [])
    assert_equal [Language["Python"]], Strategy::Extension.call(BlobStub.new("foo.py.example"), [])
  end

  def test_filename_strategy_detects_wrapped_filename
    assert_equal [Language["Dotenv"]], Strategy::Filename.call(BlobStub.new(".env.example"), [])
  end

  def test_suffix_match_is_case_insensitive
    assert_equal [Language["Markdown"]], Strategy::Extension.call(BlobStub.new("README.md.EXAMPLE"), [])
  end

  def test_non_example_names_are_unchanged
    assert_equal [Language["Markdown"]], Strategy::Extension.call(BlobStub.new("README.md"), [])
    assert_equal [Language["Dotenv"]], Strategy::Filename.call(BlobStub.new(".env"), [])
  end
end
