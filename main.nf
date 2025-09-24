
// Parameters

params.outdir = "results"

// Input bam files
// params.align_bam = "${projectDir}/data/bam/reads_mother.bam"
params.reads_bam = "${projectDir}/data/sample_bams.txt"


// Reference files
params.ref_fasta = "${projectDir}/data/ref/ref.fasta"
params.ref_index = "${projectDir}/data/ref/ref.fasta.fai"
params.ref_dict = "${projectDir}/data/ref/ref.dict"
params.intervals = "${projectDir}/data/ref/intervals.bed"


// Modules
include {SAMTOOLS_INDEX} from './modules/samtools_index.nf'
include {GATK_HAPLOTYPECALLER} from './modules/gatk_hapcall.nf'



workflow {

    // Channels for SAMTOOLS_INDEX process
    reads_ch = Channel.fromPath(params.reads_bam).splitText()
    reads_ch.view()

    SAMTOOLS_INDEX(reads_ch)

    // Channels for GATK_HAPLOTYPECALLER process
    ref_fasta_ch = Channel.value( file(params.ref_fasta) )
    ref_index_ch = Channel.value( file(params.ref_index) )
    ref_dict_ch = Channel.value( file(params.ref_dict) )
    ref_intervals_ch = Channel.value( file(params.intervals) )


    GATK_HAPLOTYPECALLER(
        SAMTOOLS_INDEX.out,
        ref_fasta_ch,
        ref_index_ch,
        ref_dict_ch,
        ref_intervals_ch
    )

    GATK_HAPLOTYPECALLER.out.vcf.view()
    GATK_HAPLOTYPECALLER.out.idx.view()
}

