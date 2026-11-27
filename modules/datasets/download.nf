process NCBI_DATASETS_DOWNLOAD_GENOME {
    tag "${meta.id}"
    label 'process_single'

    container 'community.wave.seqera.io/library/ncbi-datasets-cli_unzip:ec913708564558ae'

    input:
    tuple val(meta), val(accession)

    output:
    tuple val(meta), path("*.fna"), emit: fasta

    script:
    def args = task.ext.args ?: ''
    def prefix = task.ext.prefix ?: "${meta.id}"

    """
    datasets download genome accession ${accession} ${args}
    unzip -o ncbi_dataset.zip
    mv ncbi_dataset/data/*/*_genomic.fna "${prefix}.fna"
    """
}

process NCBI_DATASETS_DOWNLOAD_VIRUS {
    tag "${meta.id}"
    label 'process_single'

    container 'community.wave.seqera.io/library/ncbi-datasets-cli_unzip:ec913708564558ae'

    input:
    tuple val(meta), val(accession)

    output:
    tuple val(meta), path("*.fna"), emit: fasta

    script:
    def args = task.ext.args ?: ''
    def prefix = task.ext.prefix ?: "${meta.id}"

    """
    datasets download virus genome accession ${accession} ${args}
    unzip -o ncbi_dataset.zip
    mv ncbi_dataset/data/genomic.fna "${prefix}.fna"
    """
}
