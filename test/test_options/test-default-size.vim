" tests for default floaterm window size and position

function! Test_01_default_size() abort
  Log '# Defaults'
  AssertEqual 0.6, g:floaterm_width
  AssertEqual 0.5, g:floaterm_height
  AssertEqual 'center', g:floaterm_position

  Log '# Open with defaults'
  FloatermNew
  AssertEqual 0.6, b:floaterm_width
  AssertEqual 0.5, b:floaterm_height
  AssertEqual float2nr(0.6 * &columns) - 2, winwidth(0)
  AssertEqual float2nr(0.5 * (&lines - &cmdheight - 1)) - 2, winheight(0)
  FloatermKill!
  stopinsert
endfunction

call RunTests()
