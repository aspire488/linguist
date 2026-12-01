require_relative "./helper"

class TestExampleSuffixDetection < Minitest::Test
  include Linguist

  BlobStub = Struct.new(:name)

  def test_extension_strategy_trims_example_suffix
    blob = BlobStub.new("README.md.example")
    assert_equal [Language["Markdown"]], Strategy::Extension.call(blob, [])
  end

  def test_filename_strategy_trims_example_suffix
    blob = BlobStub.new(".env.example")
    assert_equal [Language["Dotenv"]], Strategy::Filename.call(blob, [])
  end

  def test_non_example_names_are_unchanged
    assert_equal [Language["Markdown"]], Strategy::Extension.call(BlobStub.new("README.md"), [])
    assert_equal [Language["Dotenv"]], Strategy::Filename.call(BlobStub.new(".env"), [])
  end

  def test_example_suffix_is_case_insensitive
    assert_equal [Language["Markdown"]], Strategy::Extension.call(BlobStub.new("README.md.EXAMPLE"), [])
  end
end
