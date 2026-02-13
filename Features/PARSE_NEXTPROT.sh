#!/bin/bash

sed 's/\ //g' nextprot_ch_interest.ttl > output2.txt


awk '

BEGIN {
    IGNORECASE=1
    print "isoform\ttype\tannotation_id\tcomment\tstart\tend"
}

# Start of a block: line contains isoform:
/^isoform\:/ {
    isoform="NA"; type="NA"; annot="NA"; comment="NA"; start="NA"; end="NA"
    in_block=1

    line=$0

    # Extract isoform
    if (match(line, /isoform\:/,m)){ isoform = line}

    next
}

# Inside a block
in_block {
    line=$0
    # Type: annotation line with a :Type;
    if (match(line, /^annotation\:*/, m)){ type = line}

    # Annotation ID
    if (match(line, /^\:entryAnnotationId*/, m)){ annot = line}

    # Comment (optional)
    if (match(line, /^rdfs\:comment*/, m)){ comment = line}

    # Start (optional)
    if (match(line, /^\:start*/, m)){ start = line}

    # End (optional)
    if (match(line, /^[[:space:]]*:end"([^"]+)"/, m)){ end = line}

    # End of block: line with only a dot
    if (line ~ /^\.$/) {
        print isoform "\t" type "\t" annot "\t" comment "\t" start "\t" end
        in_block=0
    }
} END {}
' output2.txt > output.tsv
