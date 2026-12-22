---
title: Mobile Faith
showSummary: true
summary: An offline-first faith companion app for prayer, Bible reading, notes, and Scripture memory
showDate: false
showReadingTime: false
showHeadingAnchors: false
---

### [Visit site ->](https://mobile-faith.sedadigitalstudio.com)

Mobile Faith is a free faith companion app from [Seda Digital Studio](https://sedadigitalstudio.com). It brings together the things I wanted in one place for my own walk with Christ: **a prayer list, a fully offline Bible (ASV), notes and journaling, reading plans, and Scripture memory**.

It is offered free to the community, and anyone can sign up and use it.

## Why I Built It

I had been trying to build several spiritual habits, but keeping track of them manually was difficult. My prayer list was in a notebook, but sometimes I didn't have my notebook with me. Mentally keeping track of where I was in various Scripture reading was difficult, and some days I forgot to read entirely.

I wanted something simple that I could open on my phone anywhere and trust to just work. That idea became Mobile Faith.

## What It Does
- **Today:** A home screen with the verse of the day, today's reading, the prayer list for the day, memory verses due, and recent notes
- **Bible:** All 66 books of the ASV, with search, highlights, bookmarks, and notes attached to verses
- **Prayer:** Track requests and the people they are for, mark when you have prayed, set reminders, and look back on an "answered prayers" wall
- **Notes and Journal:** Free notes, SOAP devotionals, gratitude lists, and written prayers, with verse references that link automatically
- **Grow:** Reading plans (Bible in a Year, NT in 90 Days, Psalms & Proverbs, M'Cheyne) and Scripture memory using spaced repetition
- **Reminders:** Push notifications for prayer times, individual requests, reading, and memory review, with quiet hours

## The Technical Side

The biggest design decision was making the app **offline-first**. Almost every screen has to work with no connection, so the app is built around that from the ground up:
- The entire Bible and all of your data are stored on the device in the browser's database (IndexedDB), and every screen is drawn from that local data.
- A **sync engine** queues up changes made offline and sends them to the server once you are back online, so everything you save on one device reaches your others.
- It is a **Progressive Web App (PWA)**, so it installs to your phone's home screen like a normal app without going through an app store. Notifications even have **Prayed ✓** and **Snooze** buttons that work offline.

The stack is intentionally small:
- **Backend:** Django and Django Ninja (Python), with PostgreSQL
- **Frontend:** Alpine.js, Dexie.js, and Tailwind CSS, with no Node build step at all
- **Hosting:** A Docker container that I self-host and manage with Coolify

I take security seriously, especially for something as personal as someone's prayers and journal entries. The app supports **passkeys** (fingerprint or face sign-in), **two-factor authentication** with recovery codes, an optional **app lock** with a PIN, and a strict Content Security Policy. The admin tools let me manage accounts, but **admins do not see anyone else's content**.

Because offline behavior is easy to break without noticing, the project has a test suite of over 350 tests, including end-to-end tests that run in a real browser and check that the app keeps working with the connection cut off.

## Closing Thoughts

This has been one of my favorite projects so far. It brings together many of the things I care about: my faith, backend design, security, and hosting. It was also a good opportunity to explore agentic development on a real project. More than that, it is something I use every day, and I hope it can be useful to others too.

The source code is kept private, but the app is free for anyone to use! [Try it out ->](https://mobile-faith.sedadigitalstudio.com)
