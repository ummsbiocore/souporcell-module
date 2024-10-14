$HOSTNAME = ""
params.outdir = 'results'  


if (!params.bam){params.bam = ""} 
if (!params.barcodes){params.barcodes = ""} 
if (!params.genome){params.genome = ""} 
if (!params.run_souporcell){params.run_souporcell = ""} 
if (!params.common_variants){params.common_variants = ""} 
// Stage empty file to be used as an optional input where required
ch_empty_file_1 = file("$baseDir/.emptyfiles/NO_FILE_1", hidden:true)

if (params.bam){
   Channel.fromPath(params.bam, type: 'any').map{ file -> tuple(file.baseName, file) }.set{g_3_0_g_0}
} else {
	g_3_0_g_0 = Channel.empty()
}
g_4_1_g_0 = file(params.barcodes, type: 'any')
g_5_2_g_0 = file(params.genome, type: 'any')
Channel.value(params.run_souporcell).set{g_7_4_g_0}
g_8_3_g_0 = params.common_variants && file(params.common_variants, type: 'any').exists() ? file(params.common_variants, type: 'any') : ch_empty_file_1

//* autofill
if ($HOSTNAME == "default"){
    $CPU  = 8
    $MEMORY = 32
}
//* platform
//* platform
//* autofill

process Souporcell {

publishDir params.outdir, mode: 'copy', saveAs: {filename -> if (filename =~ /${name}$/) "souporcell/$filename"}
input:
 tuple val(name), file(bam)
 path barcodes
 path fasta
 path common_variants
 val run_souporcell

output:
 path "${name}"  ,emit:g_0_inputDir00 

when:
run_souporcell == 'yes'

script:

common_variants_param = common_variants.name.startsWith('NO_FILE') ? "" : "--common_variants ${common_variants}"

clusters = params.Souporcell.clusters
ploidy = params.Souporcell.ploidy
min_alt = params.Souporcell.min_alt
min_ref = params.Souporcell.min_ref
max_loci = params.Souporcell.max_loci

//* @style @multicolumn:{clusters, ploidy},{min_alt, min_ref, max_loci}

"""
/opt/souporcell/souporcell_pipeline.py -i ${bam} -b ${barcodes} -f ${fasta} ${common_variants_param} \
-t ${task.cpus} -o ${name} \
--clusters ${clusters} --ploidy ${ploidy} \
--min_alt ${min_alt} --min_ref ${min_ref} --max_loci ${max_loci}
"""

}


workflow {



Souporcell(g_3_0_g_0,g_4_1_g_0,g_5_2_g_0,g_8_3_g_0,g_7_4_g_0)
g_0_inputDir00 = Souporcell.out.g_0_inputDir00


}

workflow.onComplete {
println "##Pipeline execution summary##"
println "---------------------------"
println "##Completed at: $workflow.complete"
println "##Duration: ${workflow.duration}"
println "##Success: ${workflow.success ? 'OK' : 'failed' }"
println "##Exit status: ${workflow.exitStatus}"
}
