-- Exploratory Data Analysis


select *
from layoffs_staging2;

select max(total_laid_off), max(percentage_laid_off)
from layoffs_staging2;

select *
from layoffs_staging2
where percentage_laid_off = 1
order by funds_raised_millions desc;

select company, sum(total_laid_off)
from layoffs_staging2
group by company
order by 2 DESC ;

select min(`date`), max(`date`)
from layoffs_staging2;

select industry, sum(total_laid_off)
from layoffs_staging2
group by industry
order by 2 DESC ;

select country, sum(total_laid_off)
from layoffs_staging2
group by country
order by 2 DESC ;

select YEAR(`date`), sum(total_laid_off)
from layoffs_staging2
group by `date`
order by 2 DESC ;

-- progression of laid_off
select substring(`DATE`,1,7) as `MONTH` , sum(total_laid_off)
from layoffs_staging2
group by `month` 
order by 1 asc;

with Rolling_total AS
(
 select substring(`DATE`,1,7) as `MONTH` , sum(total_laid_off) as total_off
from layoffs_staging2
group by `month` 
order by 1 asc
)
 select `Month`, total_off
,sum(total_off) over(order by `Month`) as rolling_total
from Rolling_total;


select company, sum(total_laid_off)
from layoffs_staging2
group by company
order by 2 DESC ;


select company, YEAR(`DATE`), sum(total_laid_off)
from layoffs_staging2
group by company , YEAR(`DATE`)
order by 3 DESC ;


with Company_Year (company, years, total_laid_off) as
(
select company, YEAR(`DATE`), sum(total_laid_off)
from layoffs_staging2
group by company , YEAR(`DATE`)
), Company_Year_Rank AS
(select*, dense_rank() over(partition by years order by total_laid_off desc) as Ranking
from Company_Year
where years is not null)

Select*
from Company_Year_Rank
where Ranking <= 5
;













