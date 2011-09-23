package PodIndexer;

use strict;
use warnings;

use Data::Dumper;

use parent ('Pod::Simple::SimpleTree');

sub new {
    my $thing = shift;
    my $self = $thing->SUPER::new(@_);
    $self->{__private_} = {toc => [], pending => 0, debug => 0};
    return $self;
}

sub _debug {
    my $self = shift;

    if (@_) {
        $self->{__private_}->{debug} = shift;
    }
    return $self->{__private_}->{debug}
}

sub _should_index {
    my ($self, $item_name) = @_;
    my @items = @{ $self->{__private_}->{index_items} };
    return scalar grep { $item_name eq $_ } @items;
}

sub _generate_index {
    my ($self, $index_items) = @_;
    $self->{__private_}->{index_items} = $index_items;
    return $self->_process_node($self->root);
    #print Dumper($self->_toc);
}

sub _pending {
    my $self = shift;

    if (@_) {
        $self->{__private_}->{pending} = shift;
    }
    return $self->{__private_}->{pending};
}

sub _toc {
    my ($self) = @_;
    return $self->{__private_}->{toc};
}

sub index_as_html {
    my ($self, $filepath, $index_items) = @_;
    $self->_generate_index($index_items);
    my $index = $self->_toc;
    my $output = '';
    my $depth = 1;
    my $prev_depth = 1;

    $filepath =~ s|.*?/([^/]+)\.pod$|$1|;

    #print "<ul>\n";

    my $done_li = 0;

    foreach my $entry (@$index) {
        my ($name, $anchor, $depth) = @$entry;

        my $indent = '&nbsp;' x (($depth -1 ) * 3) ;
        $output .= $indent;
        $output .= "[[$name|$filepath#wiki-$anchor]]<br />\n";
        $prev_depth = $depth;
    }
    return $output;
#    print "</ul>\n";

}

sub _process_node {
    my ($self, $node) = @_;
    my ($name, $attrs, @children) = @$node;
    #print "Name: $name\n";

    if ($name =~ m/head(\d)/ and $self->_should_index($name)) {
        #print "=head$1 Index entry upcoming:\n\t";
        $self->_pending($1);
    }

    foreach my $child (@children) {

        if (ref $child) {

            $self->_process_node($child);

        } else {

            my $level = $self->_pending;

            if ($level) {
                my $toc = $self->_toc;

                #print "Adding $child to $level\n";

                my $child_link = $child;
                $child_link =~ tr/ /_/;
                push @{$toc}, [ $child, $child_link, $level ];
                $self->_pending(0);

            } else {
             #   print "Text: $child\n";
            }
        }
    }
}

1;
