.. meta::
   :description: Manage files in GroupOffice: share folders and files, invite guests, edit documents online with Collabora, Office Online or OnlyOffice, and use WebDAV.

.. _files:

Files
=====

Managing and editing documents is one of the core functions of GroupOffice. Document management is integrated across
all modules such as contact management, projects, email and the files module. Collaborating on documents in
the browser using :ref:`Collabora Online <collabora_online>`, :ref:`Microsoft Office Online <officeonline>` or
:ref:`Only Office <onlyoffice>` is an essential feature in the daily workflow of GroupOffice users. Create or edit
files directly in GroupOffice and collaborate with your colleagues on spreadsheets or text documents.

GroupOffice stands out by combining powerful document management, seamless module integration, and secure real-time collaboration in one unified platform.

In the "Files" tab you can manage your personal files and share folders with other users. The files module is
integrated in most other modules as well. So you can add files to Contacts, Projects, Tasks, Appointments etc.

.. figure:: /_static/using/files/files.png
      :alt: Files module
      :width: 100%

      Home folder

The files module supports:

- :ref:`links`
- :ref:`custom-fields`
- :ref:`comments`
- :ref:`sharing`


.. _share-folders:

Share folders
-------------
It's easy to share folders in GroupOffice. Any user can do it. If you want to create a shared folder for the whole
organization it's recommended to do this as the "admin" user. Take the following steps:

1. Right click on the folder that you want to share and click 'Properties'

   .. figure:: /_static/using/files/share-folder-1.png
      :alt: Share folder 1
      :width: 50%

2. Check 'Activate sharing'

   .. figure:: /_static/using/files/share-folder-2.png
      :alt: Share folder 2
      :width: 50%

3. Add the right user groups in the 'Permissions' tab.

   .. figure:: /_static/using/files/share-folder-3.png
      :alt: Share folder 3
      :width: 50%

The folder will show up under shared for other users. Not for the user that shared it.

.. figure:: /_static/using/files/share-folder-4.png
   :alt: Share folder 4
   :width: 50%

.. note:: Visibility of files is solely dependent on the permissions defined for its containing folder. There is no way to hide individual files except to move them in a private folder.

.. _files-open-with:

Opening files
-------------

Opening files is as easy as a double click on the file of course. But you can also change the default
action. For example you might want to edit text documents with :ref:`Collabora Online <collabora_online>`, :ref:`Only Office <onlyoffice>`,
:ref:`Microsoft Office Online <officeonline>` or your :ref:`own desktop application <assistant>`.
You can view images in the online viewer or in a browser tab. To change this
right click on a file and choose "Open with...". Check the box "Remember my decision for this file type"
to make it the default. Then choose your preferred action.

.. figure:: /_static/using/files/open-with-dialog.png
  :alt: Change default open file action
  :width: 100%

Sharing individual files
------------------------

.. figure:: /_static/using/files/share-a-file.png
    :alt: Share a file
    :width: 50%

Depending on the file type and access to email, a user can share their files in the following ways:


1. **Copy direct link**: ill copy a direct link to the file to the clipboard. In order to use a direct link as copied to
the clipboard, one should be logged into GroupOffice and have access to the file's parent folder. Otherwise, they will
be redirected to the front page.

2. **Create download link**: will generate a token and create a link for that. You can copy/paste that link from the
file panel. The recipient of that link does not need to be logged in, as they access the file through the generated
token. You can optionally expire the token on a certain date.

3. **Email download link**: Does the same as (2), but sends the link directly by email.

4. **Email files**: will attach the selected file(s) to a new email message as with any other email client.


Moving to trash versus deleting
-------------------------------

As of versions 6.8.113 and 25.0.12, you can either delete a file entirely or move it to a trash folder. By moving files and folders into trash,
the user can restore it to its original location if need be. The DEL key is mapped to moving a file to trash, whereas Ctrl+DEL
will fully delete a file or folder.

When an item is moved to trash, its original permissions are kept. In other words, a user can only see a trashed item if they have permissions
to its original parent folder.

Integrations
------------

.. _assistant:

Assistant
~~~~~~~~~

The GroupOffice Assistant is a small program that you can install on your Windows, MacOS or
Linux computer. It will automatically download files opened from GroupOffice and monitor
it for changes. When the file is saved it automatically uploads it back to GroupOffice.

It also assists in mounting a network drive.

Download it for:

- :ref:`Windows <assistant-for-windows>`
- :ref:`MacOS <assistant-for-macos>`
- :ref:`Linux <assistant-for-linux>`

.. _collabora_online:

Collabora Online
~~~~~~~~~~~~~~~~

.. figure:: /_static/using/files/collabora-online.png
   :alt: Collabora Online

   Collabora Online

GroupOffice offers seamless integration with `Collabora Online <https://www.collaboraonline.com/>`_. Create or edit files directly in GroupOffice and collaborate with your colleagues on spreadsheets or text documents. For installing read the :ref:`Collabora Online installation page<collabora-online-install>`.

.. _officeonline:

Microsoft Office Online
~~~~~~~~~~~~~~~~~~~~~~~

.. figure:: /_static/using/files/microsoft-office-online.png
   :alt: Microsoft Office Online

By becoming a Microsoft partner, we can offer Microsoft Office Online to everyone.
You need an Office 365 for business subscription.

In our cloud version it's already configured by default. Right click on a file and
open with "Office Online" and make it the default if you desire.

n our cloud version it's already configured by default. Now you can open a document in the files module
with Office 365 by right clicking on a file and choose :ref:`'Open with...' <files-open-with>`.

You can also host Office Online yourself and integrate it with GroupOffice. Read more about that here:

https://docs.microsoft.com/en-us/officeonlineserver/office-online-server


.. _onlyoffice:

OnlyOffice
~~~~~~~~~~

.. figure:: /_static/using/files/onlyoffice.png
   :alt: OnlyOffice

   OnlyOffice

Run your private office with GroupOffice and `OnlyOffice <https://www.onlyoffice.com>`__.

Designed to make collaboration easy. A complete productivity suite to run your entire business with.

Edit Text Documents, Spreadsheets and Presentations online in your browser.

For installing read the :ref:`OnlyOffice installation page. <onlyoffice-install>`

.. _onlyoffice-guests:

Inviting guests
^^^^^^^^^^^^^^^

You can invite people who don't have a GroupOffice account to open a document in the browser, for example a customer
who reviews a contract. They get an e-mail with a link and don't need to log in.

To invite someone, right click on the file and choose "Share" -> "Invite guests". This is only possible for documents
that the editor can edit, in a folder where you have write permission.

- **E-mail**: the address that gets the link.
- **Permission**: "Can edit", "Can suggest changes", "Can comment" or "Can view". "Can suggest changes" turns on
  track changes, so you can accept or reject what the guest changed. Spreadsheets and presentations don't track
  changes, so there the guest can only comment.
- **Link works until**: the link stops working after this day. Leave it empty for a link that works until you
  revoke it.
- **Password (optional)**: the guest must enter it before the document opens. It isn't in the e-mail, so tell the
  guest yourself.

The guest enters their name when they open the link. Their changes and comments are shown with that name. Guests
can always download and print the document.

A guest can never do more than you can do with the file. If you can only read the file later, the guest can only
view it, and if you lose access to the file, so does the guest.

The dialog lists who you invited, whether they opened the document and when. In the more options menu (⋮) of an
invite:

- **Send the link again** sends a new link. The old link stops working, and the guest is disconnected if they have
  the document open.
- **Revoke** ends the guest's access at once. The guest is disconnected and the link doesn't work anymore.

Changes that guests make are saved as new versions of the file, owned by the person who invited them.

WebDAV
~~~~~~

You mount GroupOffice as a network drive on your workstation.

For more information read the page: :ref:`connect-a-device`.
