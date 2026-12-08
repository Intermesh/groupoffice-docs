.. meta::
   :description: Learn how permissions work in GroupOffice: read, create, write, delete and manage levels, sharing items with users and groups, and shared address books.

.. _sharing:

Sharing
=======

All items in GroupOffice are protected with permissions. For example
address books, task lists, calendars, Note categories, Billing books and 
project types have access control. When you setup permissions you can add 
user groups and users to the access control list. There are different levels of 
permission:

+-------------------+---------------------------------------------------------+
| Level             | Description                                             |
+===================+=========================================================+
| Read only         | All items are read only                                 |
+-------------------+---------------------------------------------------------+
| Create            | Users may create new items but can't change them        |
|                   | afterwards.                                             |
+-------------------+---------------------------------------------------------+
| Write             | Full write access                                       |
+-------------------+---------------------------------------------------------+
| Delete            | If an item has child items, the user can delete the     |
|                   | child items. Otherwise, the item itself can be deleted. |
+-------------------+---------------------------------------------------------+
| Manage            | The user can do everything and can also change the      |
|                   | permissions.                                            |
+-------------------+---------------------------------------------------------+

Sharing works similar for most items. You can access the share dialog via the 
menu in the address book for example:


.. figure:: /_static/using/sharing/share-menu.png
   :width: 50%
   
   Share via menu


.. figure:: /_static/using/sharing/share-dialog.png
   :width: 100%
   
   Share dialog


.. note:: If you can't find users to share with it's probably due to them being invisible. Read more about that in the
   :ref:`user-visibility` section.

Delete permissions
------------------

Delete permissions work slightly different than other standard permissions: if an entity has child entities, a user
needs manage permissions to delete that entity. In our API, we refer to such an entity as an `AclOwnerEntity`. An entity
that is part of an AclOwnerEntity is called an `AclItemEntity`. If a user wants to delete an AclItemEntity, delete
permissions are sufficient.

A real world example: a user with delete permission for a notebook can delete individual notes, but not the notebook.

Global address book
-------------------

If you want to create a global shared address book it is recommended to add
this address book as the "admin" user so it won't be deleted along with a
regular user when this employee leaves the company for example.


Default permissions
-------------------

By default items are only shared with the administrator and owner. You can change that at the :ref:`default-permissions`.
You can also add a group or user to all existing items.