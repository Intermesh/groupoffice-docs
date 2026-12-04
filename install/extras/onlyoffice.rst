.. _onlyoffice-install:

OnlyOffice
----------

.. figure:: /_static/using/files/onlyoffice.png
   :alt: OnlyOffice

   OnlyOffice

Run your private office with GroupOffice and `OnlyOffice <https://www.onlyoffice.com>`_.
Designed to make collaboration easy. A complete productivity suite to run your entire business with.
Edit Text Documents, Spreadsheets and Presentations online in your browser.

You'll need a working OnlyOffice installation first following their guides at https://www.onlyoffice.com.

When you have that setup and running. You need to install the module in GroupOffice at
:ref:`System Settings -> Modules <modules>`.

.. figure:: /_static/using/files/onlyoffice-module-install.png
   :alt: OnlyOffice Module installation
   :width: 100%

   OnlyOffice Module installation

Check the box and add the appropriate permissions in the dialog that pops up.

Now reload GroupOffice and go to System Settings -> OnlyOffice:

.. figure:: /_static/using/files/onlyoffice-systemsettings.png
   :alt: OnlyOffice System settings
   :width: 100%

   OnlyOffice System settings

Configure at least the URL to your OnlyOffice server.

Now you can open a document in the files module with OnlyOffice by right clicking on a file and
choose :ref:`'Open with...' <files-open-with>`.

.. note:: If you get a 404 error when editing because /onlyoffice is not found then you probably are missing the alias in your
   webserver configuration. The GroupOffice Debian and Docker packages automatically create this but with the tarball
   package you have to do this manually.
   :ref:`Example configuration can be found here. <webserver-aliases>`

.. _onlyoffice-guests-install:

Guests without an account
~~~~~~~~~~~~~~~~~~~~~~~~~

Users can invite people without a GroupOffice account to open a document, see :ref:`Inviting guests <onlyoffice-guests>`.
This needs:

- A secret (JWT) configured in the settings of the module and in the document server. Without it, guests can't be
  invited.
- Working e-mail settings, because the link is sent by e-mail from the system e-mail address. When the e-mail can't be
  sent, no invite is made.
- A GroupOffice URL that the guests can reach. Guests open ``/api/page.php/community/documentserver/guest/...``.

The editor works with ONLYOFFICE and with Euro-Office. The settings page of the module shows which document server
was detected, its version, and how many people can work in documents at the same time. When that limit is reached,
a guest sees a message to try again later.

A guest never gets more than the user who invited them can do with the file at that moment. Only a hash of the link's
secret is stored. Creating, sending again and revoking an invite, opening a document as a guest, failed attempts and
the connections of guests are logged in the database table ``documentserver_audit``.

