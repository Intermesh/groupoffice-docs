.. meta::
   :description: Install and configure the IMAP authenticator module so users log in to GroupOffice with an IMAP server and get users and e-mail accounts created automatically.

.. _imap-authentication:

IMAP
====

You can use an IMAP server to auto create users and e-mail accounts.

Install
-------

1. Install the *imapauthenticator* module at Start menu -> Modules
2. Reload GroupOffice

Configure
---------

Go to System Settings -> Authentication. There's a new IMAP Authentication section
there.

.. image:: ../../_static/imap/1-imap-authentication.png
   :width: 500px
   :alt: IMAP Authentication

Click on the add button to add a new IMAP server profile:

.. image:: ../../_static/imap/2-imap-server-profile.png
   :width: 500px
   :alt: IMAP Server profile

Now you should be able to login with the full e-mail address. You can't change
passwords with GroupOffice using this authentication method.