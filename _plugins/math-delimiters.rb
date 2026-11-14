# frozen_string_literal: true

# Fix LaTeX math delimiters for kramdown (GFM input).
#
# Kramdown treats \( \) \[ \] as escaped punctuation and strips the
# backslash, so \([M+2H]^{2+}\) arrives in the HTML as ([M+2H]^{2+}) and
# MathJax never sees the delimiters.
#
# This hook doubles the backslash of the four math delimiters
# ( -> \\( etc.) before kramdown runs, and kramdown unescapes them
# back to \( \) \[ \] in the generated HTML. MathJax then renders them.
#
# Fenced code blocks and inline code spans are left untouched.

module Jekyll
  module MathDelimiterFix
    # One backslash immediately followed by a math delimiter,
    # not itself preceded by another backslash (avoid double-processing).
    DELIMITER = /(?<!\\)(\\[\(\)\[\]])/

    FENCE = /^\s*(?:```|~~~)/.freeze
    CODE_SPAN = /(`+[^`]*`+)/.freeze

    def self.fix(content)
      return content if content.nil? || content.empty?

      in_fence = false
      content.each_line.map do |line|
        if line.match?(FENCE)
          in_fence = !in_fence
          line
        elsif in_fence
          line
        else
          fix_line(line)
        end
      end.join
    end

    def self.fix_line(line)
      line.split(CODE_SPAN, -1).map do |part|
        if part.start_with?('`')
          part
        else
          part.gsub(DELIMITER) { "\\#{Regexp.last_match(1)}" }
        end
      end.join
    end
  end
end

Jekyll::Hooks.register [:posts, :pages, :documents], :pre_render do |doc|
  doc.content = Jekyll::MathDelimiterFix.fix(doc.content)
end
