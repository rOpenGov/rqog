# rqog-package for R

`compiled at` 2026-12-19 15:56:32.101502

*Download data from the Quality of Government Institute data*

Quotation from [Quality of Governance institute
website](http://www.qog.pol.gu.se/)

> The QoG Institute was founded in 2004 by Professor Bo Rothstein and
> Professor Sören Holmberg. It is an independent research institute
> within the Department of Political Science at the University of
> Gothenburg. We conduct and promote research on the causes,
> consequences and nature of Good Governance and the Quality of
> Government (QoG) - that is, trustworthy, reliable, impartial,
> uncorrupted and competent government institutions.

> The main objective of our research is to address the theoretical and
> empirical problem of how political institutions of high quality can be
> created and maintained. A second objective is to study the effects of
> Quality of Government on a number of policy areas, such as health, the
> environment, social policy, and poverty. We approach these problems
> from a variety of different theoretical and methodological angles.

**Quality of Government institute** provides data in five different data
sets, both in cross-sectional and longitudinal versions:

1.  [QoG Basic
    Data](http://www.qog.pol.gu.se/data/datadownloads/qogbasicdata/)
2.  [QoG Standard
    Data](http://www.qog.pol.gu.se/data/datadownloads/qogstandarddata/)
3.  [QoG OECD Data](http://qog.pol.gu.se/data/datadownloads/qogoecddata)
4.  [QoG Expert Survey
    Data](http://www.qog.pol.gu.se/data/datadownloads/qogexpertsurveydata/)
5.  [QoG EU Regional
    Data](http://www.qog.pol.gu.se/data/datadownloads/qogeuregionaldata/)

**rqog**-package provides access to **Basic**, **Standard** and **OECD**
datasets through function [`read_qog()`](../reference/read_qog.md). In
the 2026 release **Basic** data has 266 variables, **Standard** data
1813 variables and **OECD** data 911 variables (time-series versions).
**rqog** uses *longitudinal* datasets by default that have time-series
of varying duration from majority of the indicators and countries.

Quality of Government Institute provides codebooks for all datasets:

1.  [Basic data
    codebook](http://www.qogdata.pol.gu.se/data/qog_bas_jan18.pdf)
2.  [Standard data
    codebook](http://www.qogdata.pol.gu.se/data/qog_std_jan18.pdf)
3.  [OECD data
    codebook](http://www.qogdata.pol.gu.se/data/qog_oecd_jan18.pdf)

You consult the codebooks for description of the data and indicators.

## Installation

``` r

# install.packages("remotes")
remotes::install_github("ropengov/rqog")
library(rqog)
```

## Examples

### Download data and plot numeric indicators

**Basic Data**

Basic data has a selection of most common indicators. Below is an
example on how to extract data on population and Democracy (Freedom
House/Polity) index from BRIC-countries from 1990 to 2010 and to plot
it.

``` r

library(rqog)
library(dplyr)
library(ggplot2)
library(tidyr)
# Download a local coppy of the file
basic <- read_qog(which_data="basic", data_type = "time-series")
# Subset the data
dat.l <- basic %>% 
  # filter years and countries
  filter(year %in% 1990:2010,
         cname %in% c("Russia","China","India","Brazil")) %>% 
  # select variables
  select(cname,year,p_polity2,wdi_pop1564) %>% 
  # gather to long format
  gather(., var, value, 3:4) %>% 
  # remove NA values
  filter(!is.na(value))

# Plot
ggplot(dat.l, aes(x=year,y=value,color=cname)) + 
  geom_point() + geom_line() +
  geom_text(data = dat.l %>% 
              group_by(cname) %>% 
              filter(year == max(year)),
          aes(x=year,y=value,label=cname),
          hjust=1,vjust=-1,size=3,alpha=.8) +
  facet_wrap(~var, scales="free") +
  theme_minimal() +  
  theme(legend.position = "none") +
  labs(title = "Plotting QoG basic data",
       caption = "Data: QoG Basic data")
```

![](rqog_tutorial_files/figure-html/ExampleBasic-1.png)

**Standard data**

Standard data includes the largest selection of indicators. Below is an
example on how to extract data on *Economic Performance* and *GINI index
(World Bank estimate)* from BRIC-countries and plot it.

``` r

library(rqog)
# Download a local coppy of the file
standard <- read_qog("standard", "time-series")
# Subset the data
dat.l <- standard %>% 
  # filter years and countries
  filter(year %in% 1990:2020,
         cname %in% c("Russia","China","India","Brazil")) %>% 
  # select variables
  select(cname,year,bti_ep,wdi_gini) %>% 
  # gather to long format
  gather(., var, value, 3:4) %>% 
  # remove NA values
  filter(!is.na(value))

# Plot the data
# Plot
ggplot(dat.l, aes(x=year,y=value,color=cname)) + 
  geom_point() + geom_line() +
  geom_text(data = dat.l %>% 
              group_by(cname) %>% 
              filter(year == max(year)),
          aes(x=year,y=value,label=cname),
          hjust=1,vjust=-1,size=3,alpha=.8) +
  facet_wrap(~var, scales="free") +
  theme_minimal() +  
  theme(legend.position = "none") +
  labs(title = "Plotting QoG Standard data",
       caption = "Data: QoG Standard data")
```

![](rqog_tutorial_files/figure-html/ExampleStandard-1.png)

**OECD data**

OECD data covers a smaller number of wealthier countries. In the example
below four indicators:

1.  Current health expenditure (% of GDP) `wdi_chexppgdp`
2.  Income inequality: GINI index (World Bank estimate) `wdi_gini`
3.  GNI per capita, PPP (constant 2021 international dollar)
    `wdi_gnicappppcon2021`
4.  Domestic general government health expenditure (% of GDP)
    `wdi_dgovhexp`

We will include all the countries and all the years included in the
data.

``` r

library(rqog)
# Download a local coppy of the file
oecd <- read_qog("oecd", "time-series")
# Subset the data
dat.l <- oecd %>% 
  # select variables
  select(cname,year,wdi_chexppgdp,wdi_gini,wdi_gnicappppcon2021,wdi_dgovhexp) %>% 
  # gather to long format
  gather(., var, value, 3:6) %>% 
  # remove NA values
  filter(!is.na(value))

# Plot the data
# Plot
ggplot(dat.l, aes(x=year,y=value,color=cname)) + 
  geom_point() + geom_line() +
  geom_text(data = dat.l %>% 
              group_by(var,cname) %>% 
              filter(year == max(year)),
          aes(x=year,y=value,label=cname),
          hjust=1,vjust=-1,size=3,alpha=.8) +
  facet_wrap(~var, scales="free") +
  theme_minimal() +  
  theme(legend.position = "none") +
  labs(title = "Plotting QoG OECD data",
       caption = "Data: QoG OECD data")
```

![](rqog_tutorial_files/figure-html/ExampleSocialPolicy-1.png)

### Work with metadata and factor indicators

Package is shipped with six metadata sets for each year (2016-2026),
e.g. `meta_basic_cs_2026`, `meta_basic_ts_2026`, `meta_std_cs_2026`,
`meta_std_ts_2026`, `meta_oecd_cs_2026` and `meta_oecd_ts_2026`. Data
frames for 2024 and later are generated from the original `Stata`
versions of data using the
[`create_metadata()`](../reference/create_metadata.md) function of this
package (earlier years with `tidymetadata::create_metadata()` from
`spss` files). You can create the same metadata for any labelled data
yourself with `create_metadata(read_qog(file_format = "dta"))`.

**Browsing metadata**

You can browse the content by applying `grepl` to `name` column. Let’s
find indicators containing term `Corruption` either in lower or
uppercase.

``` r

library(rqog)
meta_basic_ts_2026[grepl("Corruption", meta_basic_ts_2026$name, ignore.case = TRUE),]
```

    ##              code
    ## 13        bci_bci
    ## 30         ccp_cc
    ## 31         ccp_cc
    ## 32         ccp_cc
    ## 33         ccp_cc
    ## 34         ccp_cc
    ## 296        ti_cpi
    ## 301     vdem_corr
    ## 319      wbgi_cce
    ## 403    wdi_tacpsr
    ## 416   wjp_abs_cor
    ## 418    wjp_cj_cor
    ## 420 wjp_crsys_cor
    ##                                                                          name
    ## 13                                          The Bayesian Corruption Indicator
    ## 30                              Corruption Commission Present in Constitution
    ## 31                              Corruption Commission Present in Constitution
    ## 32                              Corruption Commission Present in Constitution
    ## 33                              Corruption Commission Present in Constitution
    ## 34                              Corruption Commission Present in Constitution
    ## 296                                              Corruption Perceptions Index
    ## 301                                                Political corruption index
    ## 319                                           Control of Corruption, Estimate
    ## 403 CPIA transparency-accountability-corruption in public sector rating (1-6)
    ## 416                                                     Absence of Corruption
    ## 418                                       Civil Justice is Free of Corruption
    ## 420                                     Criminal System is Free of Corruption
    ##     value                               label   class
    ## 13     NA                                <NA> numeric
    ## 30      1                                 Yes  factor
    ## 31      2                                  No  factor
    ## 32     90 Left explicitly to non-constitution  factor
    ## 33     96                               Other  factor
    ## 34     97                 Unable to determine  factor
    ## 296    NA                                <NA> numeric
    ## 301    NA                                <NA> numeric
    ## 319    NA                                <NA> numeric
    ## 403    NA                                <NA> numeric
    ## 416    NA                                <NA> numeric
    ## 418    NA                                <NA> numeric
    ## 420    NA                                <NA> numeric

**Assigning labels to values with metadata**

The data `rqoq` imports to R is in `.csv`-format without the labels and
names shipped together with `spss` or `Stata` formats. As such it is the
desired format to work with in R, especially with numeric indicators.
However, many of the indicators in QoG are factors meaning that they
have discrete values with a corresponding label. You can use the
metadatas to assign labels for values of such indicators. Lets take the
`ccp_cc` as an example below and first print the `value` and `label`
colums of the data.

``` r

meta_basic_ts_2026 %>% filter(code == "ccp_cc") %>% select(value,label)
```

    ##   value                               label
    ## 1     1                                 Yes
    ## 2     2                                  No
    ## 3    90 Left explicitly to non-constitution
    ## 4    96                               Other
    ## 5    97                 Unable to determine

Currently we have basic data in R in an object called `basic`. Lets see
the frequencies of each value

``` r

basic %>% count(ccp_cc)
```

    ##   ccp_cc    n
    ## 1      1  591
    ## 2      2 9800
    ## 3     96  274
    ## 4     NA 1920

Now, using the metadata with assign values with corresponding labels

``` r

basic %>% 
  count(ccp_cc) %>% 
  mutate(ccp_cc_lab = meta_basic_ts_2026[meta_basic_ts_2026$code == "ccp_cc",]$label[match(ccp_cc,meta_basic_ts_2026[meta_basic_ts_2026$code == "ccp_cc",]$value)])
```

    ##   ccp_cc    n ccp_cc_lab
    ## 1      1  591        Yes
    ## 2      2 9800         No
    ## 3     96  274      Other
    ## 4     NA 1920       <NA>

So, lets find two factor variables with few more values from the
*cross-sectional* data

``` r

meta_basic_cs_2026 %>% 
  filter(class =="factor") %>% 
  group_by(code) %>% 
  summarise(n_of_values = n()) %>% 
  arrange(desc(n_of_values))
```

    ## # A tibble: 19 × 2
    ##    code           n_of_values
    ##    <chr>                <int>
    ##  1 gol_pr                  28
    ##  2 gol_est_spec            12
    ##  3 ht_colonial             11
    ##  4 ht_region               10
    ##  5 vdem_regimeamb          10
    ##  6 ccp_slave                7
    ##  7 cpds_tg                  7
    ##  8 wdi_region               7
    ##  9 ccp_cc                   5
    ## 10 ccp_childwrk             5
    ## 11 ccp_equal                5
    ## 12 ccp_freerel              5
    ## 13 ccp_strike               5
    ## 14 fhn_fotnst               3
    ## 15 gol_est                  3
    ## 16 nelda_mbbe               3
    ## 17 nelda_mtop               3
    ## 18 nelda_oa                 3
    ## 19 nelda_rpae               3

Lets take these two factors and summarise the regime types per regions

``` r

meta_basic_cs_2026 %>% 
  filter(code %in% c("ht_region","ht_colonial")) %>% 
  distinct(code, .keep_all = TRUE)
```

    ##          code                  name value
    ## 1 ht_colonial       Colonial Origin     0
    ## 2   ht_region Region of the country     1
    ##                                                  label  class
    ## 1 Never colonized by a Western overseas colonial power factor
    ## 2                 Eastern Europe and post Soviet Union factor

``` r

# lets download the cross-sectional data first
basic_cs <- read_qog(which_data = "basic", data_type = "cross-sectional")

plot_d <- basic_cs %>% 
  # group by region
  group_by(ht_region) %>% 
  # count per group frequencies of each regime type
  count(ht_colonial) %>%
  ungroup() %>% 
  # label
  mutate(ht_region_lab = meta_basic_ts_2026[meta_basic_ts_2026$code == "ht_region",]$label[match(ht_region,meta_basic_ts_2026[meta_basic_ts_2026$code == "ht_region",]$value)],
         ht_colonial_lab = meta_basic_ts_2026[meta_basic_ts_2026$code == "ht_colonial",]$label[match(ht_colonial,meta_basic_ts_2026[meta_basic_ts_2026$code == "ht_colonial",]$value)]) %>% 
  na.omit()
head(plot_d)
```

    ## # A tibble: 6 × 5
    ##   ht_region ht_colonial     n ht_region_lab                      ht_colonial_lab
    ##       <int>       <int> <int> <chr>                              <chr>          
    ## 1         1           0    28 Eastern Europe and post Soviet Un… Never colonize…
    ## 2         2           2    18 Latin America                      Spanish        
    ## 3         2           6     1 Latin America                      French         
    ## 4         2           7     1 Latin America                      Portuguese     
    ## 5         3           0     4 North Africa & the Middle East     Never colonize…
    ## 6         3           3     1 North Africa & the Middle East     Italian

``` r

# lets abbreviate option '0. Never colonized by a Western overseas colonial power' to '0. Never'
plot_d$ht_colonial_lab[plot_d$ht_colonial_lab == "0. Never colonized by a Western overseas colonial power"] <- '0. Never'
```

Then we can create a simple bar plot

``` r

# indicators names from metadata
ind_name <- unique(meta_basic_cs_2026[meta_basic_cs_2026$code == "ht_colonial",]$name)
group_name <- unique(meta_basic_cs_2026[meta_basic_cs_2026$code == "ht_region",]$name)

ggplot(plot_d, aes(x=ht_colonial_lab,y=n)) + 
  geom_col() + 
  facet_wrap(~ht_region_lab, scales = "free") + 
  theme_minimal() + theme(axis.text.x = element_text(angle = 90, size = 7)) +
  labs(title = paste0(ind_name," by ",group_name ), 
       caption = "Data: Quality of Government institute", x = NULL, y = "number of countries") +
  coord_flip()
```

![](rqog_tutorial_files/figure-html/unnamed-chunk-10-1.png)

``` r

sessionInfo()
```

    ## R version 4.6.2 (2026-10-29)
    ## Platform: x86_64-pc-linux-gnu
    ## Running under: Ubuntu 26.04.1 LTS
    ## 
    ## Matrix products: default
    ## BLAS:   /usr/lib/x86_64-linux-gnu/openblas-pthread/libblas.so.3 
    ## LAPACK: /usr/lib/x86_64-linux-gnu/openblas-pthread/libopenblasp-r0.3.32.so;  LAPACK version 3.12.0
    ## 
    ## locale:
    ##  [1] LC_CTYPE=C.UTF-8       LC_NUMERIC=C           LC_TIME=C.UTF-8       
    ##  [4] LC_COLLATE=C.UTF-8     LC_MONETARY=C.UTF-8    LC_MESSAGES=C.UTF-8   
    ##  [7] LC_PAPER=C.UTF-8       LC_NAME=C              LC_ADDRESS=C          
    ## [10] LC_TELEPHONE=C         LC_MEASUREMENT=C.UTF-8 LC_IDENTIFICATION=C   
    ## 
    ## time zone: UTC
    ## tzcode source: system (glibc)
    ## 
    ## attached base packages:
    ## [1] stats     graphics  grDevices utils     datasets  methods   base     
    ## 
    ## other attached packages:
    ## [1] tidyr_1.3.2   ggplot2_4.0.5 dplyr_1.2.1   rqog_0.5.2026
    ## 
    ## loaded via a namespace (and not attached):
    ##  [1] gtable_0.3.6       jsonlite_2.0.0     compiler_4.6.2     tidyselect_1.2.1  
    ##  [5] jquerylib_0.1.4    scales_1.4.0       systemfonts_1.3.6  textshaping_1.1.0 
    ##  [9] yaml_2.3.12        fastmap_1.2.0      readxl_1.6.0       R6_2.6.1          
    ## [13] labeling_0.4.3     generics_0.1.4     knitr_1.52         htmlwidgets_1.6.4 
    ## [17] forcats_1.0.1      tibble_3.3.1       desc_1.4.3         RColorBrewer_1.1-3
    ## [21] bslib_0.12.0       pillar_1.11.1      rlang_1.3.0        utf8_1.2.6        
    ## [25] cachem_1.1.0       xfun_0.64          fs_2.1.0           sass_0.5.0        
    ## [29] S7_1.0.1           otel_0.3.0         cli_3.6.6          withr_3.0.3       
    ## [33] pkgdown_2.2.1      magrittr_2.0.5     grid_4.6.2         digest_0.6.39     
    ## [37] haven_2.6.1        hms_1.1.4          lifecycle_1.0.5    vctrs_0.7.4       
    ## [41] evaluate_1.0.5     glue_1.8.1         farver_2.1.2       cellranger_1.1.0  
    ## [45] ragg_1.6.0         purrr_1.3.0        rmarkdown_2.32     tools_4.6.2       
    ## [49] pkgconfig_2.0.3    htmltools_0.5.9
