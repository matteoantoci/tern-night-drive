#!/usr/bin/perl
# Prints a CSS file with !important on every declaration, for a Tern CSS patch: a theme's rules count
# as !important, a patch's rules do not. Comments, strings and url() stay as they are. Declarations
# in @keyframes (where !important is invalid), declarations that already have it and at-rules such as
# @import stay as they are. A last declaration without ';' before '}' also gets it.
use strict;
use warnings;

local $/;
my $css = <>;
my $out = '';
my $decl = '';    # the text of the declaration or prelude since the last '{', '}' or ';'
my @blocks;       # one kind per open block: rule, keyframes or group

sub finish_decl {
	return unless @blocks && $blocks[-1] eq 'rule';
	return unless $decl =~ /:/ && $decl !~ /!important\s*$/;
	$out =~ s/(\s*)\z/ !important$1/;
}

while ($css =~ m{\G(/\*.*?\*/|"(?:[^"\\]|\\.)*"|'(?:[^'\\]|\\.)*'|url\([^)]*\)|[{};]|[^{};/"'u]+|.)}gsc) {
	my $t = $1;
	if ($t eq '{') {
		my $parent = @blocks ? $blocks[-1] : '';
		my $kind = $decl =~ /^\s*\@(?:-\w+-)?keyframes\b/ ? 'keyframes'
			: $parent eq 'keyframes' ? 'frame'
			: ($decl =~ /^\s*\@/ && $parent ne 'rule') ? 'group'
			: 'rule';
		push @blocks, $kind;
		$out .= $t;
		$decl = '';
	} elsif ($t eq '}' || $t eq ';') {
		finish_decl();
		pop @blocks if $t eq '}';
		$out .= $t;
		$decl = '';
	} else {
		$out .= $t;
		$decl .= $t unless $t =~ m{^/\*};
	}
}
print $out;
