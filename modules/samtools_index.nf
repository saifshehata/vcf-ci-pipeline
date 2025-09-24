process SAMTOOLS_INDEX {

    container 'community.wave.seqera.io/library/samtools:1.22.1--eccb42ff8fb55509'

    publishDir params.outdir, mode: 'copy'

    input:
        path input_bam
    
    output:
        tuple path(input_bam), path("${input_bam}.bai")
    
    script:
        """
        samtools index ${input_bam}
        """
}
