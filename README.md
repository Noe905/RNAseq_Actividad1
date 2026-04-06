# RNA-seq Analysis Pipeline (Actividad 1)

## Descripción
Este proyecto implementa un pipeline completo de análisis de datos RNA-seq, desde el control de calidad de las lecturas hasta la obtención de conteos génicos.

## Estructura del proyecto

## Pipeline

El pipeline incluye los siguientes pasos:

1. Control de calidad con FastQC  
2. Filtrado con TrimGalore  
3. Alineamiento con HISAT2  
4. Procesamiento con SAMtools  
5. Evaluación con Qualimap  
6. Conteo de genes con HTSeq  

## Ejecución

Activar entorno:

conda activate rnaseq_env

Ejecutar pipeline:

cd scripts
./pipeline.sh


## Resultados

- BAM alineado
- Informes de calidad
- Conteos génicos (`counts.txt`)
- Visualización de porcentajes (`p7_plot.png`)

## Autor
Noelia

