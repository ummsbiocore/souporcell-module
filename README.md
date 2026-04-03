# Souporcell module

#### Cluster mixed-genotype scRNA-seq experiments by individual  ([<span style="color:blue">code</span>](https://github.com/wheaton5/souporcell), [<span style="color:blue">paper</span>](https://doi.org/10.1038/s41592-020-0820-1)).

##### **Module Input:**

* Sorted BAM file
* Barcodes.tsv as output from cellranger.

##### **Steps:**
1. Remapping (minimap2)
2. Calling candidate variants (freebayes)
3. Cell allele counting (vartrix)
4. Clustering cells by genotype
5. Calling doublets (troublet)
6. Calling cluster genotypes and inferring amount of ambient RNA