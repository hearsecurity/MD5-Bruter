#!/usr/bin/perl 

use strict; 
use Digest::MD5 qw(md5_hex);

print "---------------------------\n";
print "  Type 1 for encrypt mode  \n"; 
print "  Type 2 for decrypt mode  \n"; 
print "---------------------------\n"; 

print "Mode: "; 
my $mode = <STDIN>; 

if ($mode == 1) {
    
    print "Type string to encrypt: ";
    my $input_string = <STDIN>; 
    chomp($input_string); 

    my $md5_hash = md5_hex($input_string);
    print "Original string: $input_string\n";
    print "MD5 hash: $md5_hash\n";

}else{
    print "Enter the hash: ";
    my $hash = <STDIN>; 
    chomp($hash); 

    print "[*] Starting to brute...\n"; 

    my @words; 
    my $filename = 'words.txt';

    open my $fh, '<', $filename;
    while (my $line = <$fh>) {
       chomp $line;
       push @words, split(/\s+/, $line);
    }
    close $fh;

    foreach(@words) {

        my $prog_hash = md5_hex($_);
    
        if($prog_hash eq $hash) {
            print "[+] Found: ".$_."\n";
            last;  
        }else{
            print "[-] Not Found: ".$_."\n"; 
        }

    }
}
