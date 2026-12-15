" gruvbox-community links Identifier to the plain foreground color unless
" g:gruvbox_legacy_language_groups is set (which affects every language).
" Color only Perl variables, with arrays (@foo) distinct from scalars ($foo).

" Same pattern as the stock perlVarPlain, restricted to the @ sigil. Defined
" later, so it wins over perlVarPlain when both match at the same position.
syn match perlVarArray "@\$*\%(\I\i*\)\=\%(\%(::\|'\)\I\i*\)*\%(::\|\i\@<=\)" contains=perlPackageRef nextgroup=perlVarMember,perlVarSimpleMember,perlPostDeref
syn match perlVarArray "@[-+]"
" Also apply in expressions, interpolated strings, regexes and formats.
syn cluster perlExpr        add=perlVarArray
syn cluster perlInterpDQ    add=perlVarArray
syn cluster perlInterpSlash add=perlVarArray
syn region perlFormat matchgroup=perlStatementIOFunc start="^\s*\<format\s\+\k\+\s*=\s*$"rs=s+6 end="^\s*\.\s*$" contains=perlFormatName,perlFormatField,perlVarPlain,perlVarPlain2,perlVarArray

" Scalars ($foo, $#foo, $foo{...}, ${...})
hi link perlVarPlain        GruvboxBlue
hi link perlVarSimpleMember GruvboxBlue
hi link perlVarNotInMatches GruvboxBlue
hi link perlVarSlash        GruvboxBlue
" Arrays (@foo)
hi link perlVarArray        GruvboxAqua
" Hashes (%foo, %{...})
hi link perlVarPlain2       GruvboxYellow
