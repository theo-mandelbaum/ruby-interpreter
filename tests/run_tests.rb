#!/usr/bin/env ruby

require_relative 'test_lexer'
require_relative 'test_parser'

class TestRunner
  def initialize
    @total_tests = 0
    @total_passed = 0
    @total_failed = 0
  end

  def run_all_tests
    puts "=" * 60
    puts "RUNNING ALL TESTS FOR LEXER AND PARSER"
    puts "=" * 60

    # Capture test results
    lexer_results = capture_test_results { LexerTest.new.run_all_tests }
    parser_results = capture_test_results { ParserTest.new.run_all_tests }

    # Display summary
    display_summary(lexer_results, parser_results)
  end

  private

  def capture_test_results
    original_stdout = $stdout
    captured_output = StringIO.new
    $stdout = captured_output

    begin
      yield
    ensure
      $stdout = original_stdout
    end

    # Extract test counts from output
    output = captured_output.string
    extract_test_counts(output)
  end

  def extract_test_counts(output)
    lines = output.split("\n")
    total_line = lines.find { |line| line.include?("Total tests:") }
    passed_line = lines.find { |line| line.include?("Passed:") }
    failed_line = lines.find { |line| line.include?("Failed:") }

    {
      total: total_line ? total_line.split(": ")[1].to_i : 0,
      passed: passed_line ? passed_line.split(": ")[1].to_i : 0,
      failed: failed_line ? failed_line.split(": ")[1].to_i : 0
    }
  end

  def display_summary(lexer_results, parser_results)
    puts "\n" + "=" * 60
    puts "TEST SUMMARY"
    puts "=" * 60

    puts "\nLexer Tests:"
    puts "  Total: #{lexer_results[:total]}"
    puts "  Passed: #{lexer_results[:passed]}"
    puts "  Failed: #{lexer_results[:failed]}"
    puts "  Success Rate: #{calculate_success_rate(lexer_results)}%"

    puts "\nParser Tests:"
    puts "  Total: #{parser_results[:total]}"
    puts "  Passed: #{parser_results[:passed]}"
    puts "  Failed: #{parser_results[:failed]}"
    puts "  Success Rate: #{calculate_success_rate(parser_results)}%"

    @total_tests = lexer_results[:total] + parser_results[:total]
    @total_passed = lexer_results[:passed] + parser_results[:passed]
    @total_failed = lexer_results[:failed] + parser_results[:failed]

    puts "\nOverall Results:"
    puts "  Total Tests: #{@total_tests}"
    puts "  Total Passed: #{@total_passed}"
    puts "  Total Failed: #{@total_failed}"
    puts "  Overall Success Rate: #{calculate_success_rate({total: @total_tests, passed: @total_passed, failed: @total_failed})}%"

    puts "\n" + "=" * 60
    if @total_failed == 0
      puts "🎉 ALL TESTS PASSED! 🎉"
    else
      puts "❌ #{@total_failed} TESTS FAILED"
    end
    puts "=" * 60
  end

  def calculate_success_rate(results)
    return 0.0 if results[:total] == 0
    (results[:passed].to_f / results[:total] * 100).round(2)
  end
end

# Additional utility class for StringIO if not available
class StringIO
  def initialize(string = "")
    @string = string
  end

  def write(str)
    @string << str
  end

  def string
    @string
  end
end

# Run all tests
if __FILE__ == $0
  TestRunner.new.run_all_tests
end
