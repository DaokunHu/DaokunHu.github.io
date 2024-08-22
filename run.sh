pkill -f jekyll
bundle exec jekyll serve -H 0.0.0.0 -P 443 --detach --ssl-key dookoen.com.key --ssl-cert dookoen.com_public.crt
