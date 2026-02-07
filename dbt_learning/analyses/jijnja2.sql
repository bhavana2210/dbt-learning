{# {%-set fruits=['apple','banana','cherry','dragonfruit','grapes']-%}
{%-for i in fruits-%}
{{i}}
{%endfor%} #}


{%-set fruits=['apple','banana','cherry','dragonfruit','grapes']-%}
{%-for i in fruits-%}
    {%-if i!='cherry'-%}
        {{i}}
    {%-else-%}
        I hate {{i}}
    {%endif%}
{%endfor%}