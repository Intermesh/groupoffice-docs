.. meta::
   :description: System requirements for GroupOffice 26.0: supported operating system, web server, MySQL or MariaDB version, PHP 8.2 and the required PHP extensions.

.. _system-requirements:

System requirements
===================

GroupOffice 26.0 has the following requirements in order to be officially supported:

.. table:: Software
   :widths: auto

   ====================  ===========================================================
   Type                  Requirement
   ====================  ===========================================================
   Operating System      Linux / Docker
   Webserver             Apache 2.4.x+ / php-fpm or fastcgi
   Database              MySQL 5.7+ / MariaDB 10.0.5+
   Programming language	 PHP 8.2+
   ====================  ===========================================================

.. note:: GroupOffice will run on Nginx + fpm, but we currently have no documentation on this.

Required PHP Extensions
+++++++++++++++++++++++

- pcre
- mbstring
- ctype
- date
- iconv
- curl
- zip
- soap
- gd
- pdo
- pdo_mysql (With mysqlnd, nd_pdo_mysql)
- mysqlnd
- calendar
- intl

Recommended:

- acpu (for better caching performance)
- SourceGuardian (For professional version with Intermesh support)

.. tip:: The install procedure will warn you if any of these modules is missing.
