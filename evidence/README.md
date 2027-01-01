# What the riot estimates can rule out

Sam van Noort and Tanushree Goyal, [Is Ethnic Violence Self-Perpetuating?](https://doi.org/10.1177/00220027251383563). Page numbers for the article below refer to the 49-page printout of the SAGE article. Use the table and paragraph headings for other editions.

## Annual recurrence

Table 3, article PDF p. 17. Column 1 gives the observed association. Column 3 estimates how a prior riot affects the probability of another riot using the timing of festivals.

![Table 3, row for a prior riot and the festival instrument](annual.png)

The rounded instrumental-variable estimate gives −9.4 ± 1.96 × 20.1 percentage points. The conventional 95% interval **runs from −48.8 to +30.0 points**. It includes both zero and the observed +7.5 points. This comparison does not test whether the estimates differ or establish that they measure the same effect.

## What the precision statement covers

Immediately after Table 3, article PDF p. 19. The authors correctly specify that the half-point bound applies to the reduced form, the effect of a Friday festival on subsequent riots.

![The authors describe precision on the festival scale](precision.png)

![The next paragraph interprets these results for recurrence](inference.png)

A festival moves the probability of a prior riot by about 0.013. If the effect of that riot were 0.075, the expected change on the festival scale would be 0.013 × 0.075 = 0.000975, or **0.098 percentage points**. That fits inside the reported bound. This is why the evidence leaves considerable uncertainty about recurrence. [Calculation and assumptions](../findings/f001_recurrence_precision/README.md)

## Six-month comparison

[Appendix](https://journals.sagepub.com/doi/suppl/10.1177/00220027251383563/suppl_file/sj-pdf-1-jcr-10.1177_00220027251383563.pdf#page=3), Table A1, p. 3. The shorter interval yields an even larger standard error. [R estimates](../reproduction/results/halfyear.csv)

![Table A1, six-month lag estimates and standard errors](half_year.png)

## Source files and crops

The images are rectangular excerpts rendered with Poppler at 144 dpi. The [crop commands](render.sh) use the local filenames in [the checksum list](sources.sha256). From a directory containing those PDFs, run `sh /path/to/evidence/render.sh` to render the images there. A different printing or edition will have different coordinates.
