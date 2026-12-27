" tests for default cwd following the current/last file buffer directory

function! Test_01_default_cwd_follows_buffer() abort
  let g:dir = tempname()
  call mkdir(g:dir, 'p')
  let g:file = g:dir . '/sample.txt'
  call writefile(['sample'], g:file)

  Log '# New floaterm uses the current buffer directory'
  execute 'edit ' . fnameescape(g:file)
  FloatermNew
  AssertEqual g:dir, b:floaterm_cwd
  FloatermKill!
  stopinsert

  Log '# New floaterm falls back to the last file directory'
  enew
  FloatermNew
  AssertEqual g:dir, b:floaterm_cwd
  FloatermKill!
  stopinsert

  call delete(g:file)
  call delete(g:dir, 'd')
endfunction

call RunTests()
