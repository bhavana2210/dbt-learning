{# {%set inc_flag=1%}
{%set last_update=3%}
select * from 
{{ref('bronze_sales')}}
{%if inc_flag==1%}
where date_sk > {{last_update}}
{%endif%} #}


{%set inc_flag=1%}
{%set last_update=3%}
{%set col_list=['sales_id','date_sk','gross_amount']%} {#to get only selected columns#}
select 
{%for i in col_list%}
{{i}} {%if not loop.last%}, {%endif%}
{%endfor%}
from 
{{ref('bronze_sales')}}
{%if inc_flag==1%}
where date_sk > {{last_update}}
{%endif%}