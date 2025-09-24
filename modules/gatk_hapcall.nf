process GATK_HAPLOTYPECALLER {

    container 'community.wave.seqera.io/library/gatk4:4.6.2.0--295bcaadd4b2818c'

    publishDir params.outdir, mode: 'copy'

    input:
        tuple path(input_bam), path(input_bam_index)
        path ref_fasta
        path ref_index
        path ref_dict
        path intervals
    
    output:
        path "${input_bam}.vcf", emit: vcf
        path "${input_bam}.vcf.idx", emit: idx

    
    script:
        """
        gatk HaplotypeCaller \
            -R ${ref_fasta} \
            -I ${input_bam} \
            -O ${input_bam}.vcf \
            -L ${intervals}
        """
}
