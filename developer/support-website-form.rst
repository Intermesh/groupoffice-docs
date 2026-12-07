.. _support-website-form:

Support form on a website
=========================

This page explains how a form on your website can create tickets in the :ref:`support` module with the
:doc:`JMAP API <jmap>`. There is an example plugin for WordPress, but the same API calls work from any website or
programming language.

The visitor doesn't need a GroupOffice account. Like a ticket that was sent by e-mail, the visitor is matched to an
existing user or contact by e-mail address, or added as a contact.

.. note:: Adding the message as the first comment of the ticket, with attachments, needs GroupOffice 26.0.67 or newer.
   With an older version, put the message in the description of the ticket. See :ref:`support-website-form-older`.

How it works
------------

The website talks to GroupOffice with an API key of a separate user, the API user. For each submitted form it:

1. finds the customer by e-mail address, or creates a contact,
2. uploads the attachments,
3. creates the ticket and its first comment, with the message and the attachments, in one request.

The first comment is posted with ``"mailStatus": "received"``. GroupOffice then shows the customer as its author, and
doesn't e-mail it to the customer, because it's their own message.

.. warning:: Without ``"mailStatus": "received"`` GroupOffice treats a comment of the API user as a reply of an agent
   and e-mails it to the customer. A form that posts such comments can be abused to send e-mail to any address that a
   visitor fills in.

GroupOffice only accepts ``"mailStatus": "received"`` for the first comment of a ticket that the API user created
itself. Any other comment with it is refused with a validation error on ``mailStatus``.

Set up GroupOffice
------------------

1. Install the "API keys" module at :ref:`System settings → Modules <modules>`.
2. Create a support list for the website, for example "Website".
3. Create an address book for new customers from the website, for example "Website customers".
4. Create a user for the API, for example "website". It doesn't need to log in.
5. Give this user :ref:`permission <modules-permissions>` to use the Support, Address book and Comments modules.
6. Give the user **Create** permission on the support list and on the address book, and nothing more.
7. Create an API key for this user at System settings → API keys, see :doc:`jmap`.

With **Create** permission the key can add tickets, and read the tickets and contacts of the website list and address
book only. Move tickets to another support list after triage to keep them out of reach of the key.

Keep the API key on the web server. Never send it to the browser: the key can also add comments that are e-mailed to
customers. When the website is compromised, delete the key right away and create a new one.

API calls
---------

Send the calls to ``https://your.host/api/jmap.php`` with the header ``Authorization: Bearer <API key>``. See
:doc:`jmap` for the API in general.

Find or create the customer
```````````````````````````

Find a user or contact by e-mail address. ``preferUser`` puts users first:

.. code-block:: json

   [["Principal/query", {"filter": {"email": "jane@example.com", "preferUser": true}, "limit": 1}, "q"]]

When nothing is found, create a contact:

.. code-block:: json

   [["Contact/set", {"create": {"c": {
      "addressBookId": 12, "isOrganization": false, "firstName": "Jane", "lastName": "Doe",
      "emailAddresses": [{"type": "work", "email": "jane@example.com"}]
   }}}, "c"]]

The customer of a ticket is a principal ID: a user ID like ``"4"``, or ``"Contact:<id>"`` for a contact.

Upload the attachments
``````````````````````

Send each file as the body of a POST request to ``https://your.host/api/upload.php``, with the headers:

- ``Authorization: Bearer <API key>``
- ``Content-Type``: the type of the file, like ``application/pdf``
- ``X-File-Name``: the file name, encoded as ``UTF-8''`` followed by the URL-encoded name, like
  ``UTF-8''invoice%202026.pdf``

The response has status 201 and the blob ID in ``id``.

Create the ticket and its first comment
```````````````````````````````````````

Create both in one request. The comment refers to the new ticket with a result reference:

.. code-block:: json

   [
      ["SupportTicket/set", {"create": {"t": {
         "tasklistId": "3",
         "customerId": "Contact:57",
         "title": "Question about my invoice",
         "start": "2026-12-07",
         "due": "2026-12-08"
      }}}, "t"],
      ["Comment/set", {"create": {"c": {
         "entity": "SupportTicket",
         "#entityId": {"resultOf": "t", "name": "SupportTicket/set", "path": "/created/t/id"},
         "text": "Hello,<br>please see the attached invoice.",
         "mailStatus": "received",
         "attachments": [{"blobId": "4fdcb0312947ed7a7b6db24b3c4aa812fb5cdf90", "name": "invoice 2026.pdf"}]
      }}}, "c"]
   ]

Check ``notCreated`` in both responses. The calls are not one transaction: when the comment is refused, the ticket
exists without its message. Log the ticket ID then, because the API user can't delete it.

The text of the comment is HTML. Escape the text of the visitor and convert line breaks to ``<br>``.

GroupOffice refuses a comment that looks like a script, also when it's escaped or encoded. For example, the escaped text
``&lt;script&gt;`` and ``%3Cscript%3E`` are refused, and so is ``javascript:`` in plain text. A customer who pastes code
or an error message would then lose their message. The WordPress plugin prevents this: it replaces ``<`` and ``>`` with
the look-alikes ``‹`` and ``›``, and puts a zero-width space in ``javascript:``, ``style=`` and encoded characters like
``%3C``.

Who is notified
---------------

- The agents get the "new ticket" notification when it's enabled for the support list, see :ref:`support`.
- The customer doesn't get an e-mail. The auto reply of a support list is only sent for tickets that arrive by e-mail.
  Show a confirmation on the website instead.
- The customer gets an e-mail when an agent replies.

.. _support-website-form-older:

Versions before 26.0.67
-----------------------

Older versions don't know ``"mailStatus": "received"``: they ignore it and e-mail the comment to the customer. Check the
version first. The ``version`` property of the JMAP session, a GET request to ``https://your.host/api/jmap.php`` with the
API key, has it.

With an older version, put the message in the ``description`` of the ticket and don't add a comment or attachments:

.. code-block:: json

   [["SupportTicket/set", {"create": {"t": {
      "tasklistId": "3", "customerId": "Contact:57", "title": "Question about my invoice",
      "description": "Hello,\nplease see the attached invoice.", "start": "2026-12-07", "due": "2026-12-08"
   }}}, "t"]]

The description is plain text.

Protect the form against spam
-----------------------------

Bots fill in forms on websites. Check every submission before you send it to GroupOffice:

- a CSRF token, like a WordPress nonce,
- a hidden honeypot field that people leave empty and bots fill in,
- a minimum time between showing and submitting the form, with a signed timestamp,
- a limit of the number of tickets per IP address and in total per hour,
- optionally a CAPTCHA, like Cloudflare Turnstile,
- the length of the fields, and the number, size and type of the attachments. Detect the type from the file, not from
  what the browser says.

Take the IP address from the connection. Behind a proxy or CDN, use the header that your proxy sets, not
``X-Forwarded-For`` as sent by the visitor.

The e-mail address isn't verified. Like a forged sender of an e-mail, a visitor can create a ticket in the name of an
existing customer. Check the ticket before you reply with information that only the customer should see.

WordPress plugin
----------------

The example plugin for WordPress does all of the above:

https://github.com/Intermesh/groupoffice/tree/master/www/go/modules/community/apikeys/examples/wordpress-support

1. Copy the ``wordpress-support`` folder to ``wp-content/plugins/`` and activate "GroupOffice Support Form".
2. Go to Settings → GroupOffice Support and fill in the URL of GroupOffice, the API key, the ID of the support list and
   the ID of the address book.
3. Put the shortcode ``[groupoffice_support_form]`` on a page.
4. Exclude that page from your page cache. A cached form has an expired token, and then every submission fails.

The plugin checks the version of GroupOffice and puts the message in the description with versions before 26.0.67. It
shows a warning on its settings page then. Its ``README.md`` describes the settings.

It's an example. Test it on a staging site and adjust it to your website.
