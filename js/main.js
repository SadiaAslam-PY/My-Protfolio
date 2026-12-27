(function () {
  'use strict';
  var $ = function (s, r) { return (r || document).querySelector(s); };
  var $$ = function (s, r) { return Array.prototype.slice.call((r || document).querySelectorAll(s)); };

  /* Footer year */
  $('#year').textContent = new Date().getFullYear();

  /* Theme picker */
  var sel = $('#theme'), themes = ['aurora', 'daylight', 'forest'];
  function setTheme(t) {
    if (themes.indexOf(t) < 0) t = 'aurora';
    document.documentElement.setAttribute('data-theme', t); sel.value = t;
    try { localStorage.setItem('theme', t); } catch (e) {}
  }
  var saved = 'aurora'; try { saved = localStorage.getItem('theme') || 'aurora'; } catch (e) {}
  setTheme(saved);
  sel.addEventListener('change', function () { setTheme(sel.value); });

  /* Mobile menu */
  var btn = $('.menu-btn'), nav = $('#nav');
  function setMenu(open) {
    nav.classList.toggle('open', open);
    btn.setAttribute('aria-expanded', String(open));
  }
  btn.addEventListener('click', function () { setMenu(!nav.classList.contains('open')); });
  nav.addEventListener('click', function (e) { if (e.target.tagName === 'A') setMenu(false); });
  document.addEventListener('keydown', function (e) {
    if (e.key === 'Escape' && nav.classList.contains('open')) { setMenu(false); btn.focus(); }
  });

  /* Active section highlighting */
  var links = $$('#nav a'), sections = $$('main section');
  function markActive() {
    var y = window.scrollY + 120, current = sections[0].id;
    sections.forEach(function (s) { if (s.offsetTop <= y) current = s.id; });
    if (window.innerHeight + window.scrollY >= document.body.offsetHeight - 4) current = sections[sections.length - 1].id;
    links.forEach(function (a) {
      var on = a.getAttribute('href') === '#' + current;
      a.classList.toggle('active', on);
      if (on) a.setAttribute('aria-current', 'true'); else a.removeAttribute('aria-current');
    });
  }

  /* Back to top */
  var top = $('#top');
  function onScroll() { top.hidden = window.scrollY < 500; markActive(); }
  window.addEventListener('scroll', onScroll, { passive: true });
  top.addEventListener('click', function () { window.scrollTo({ top: 0 }); $('#home h1').setAttribute('tabindex', '-1'); $('#home h1').focus(); });
  onScroll();

  /* Project filters */
  var chips = $$('.chip'), cards = $$('#gallery .proj'), empty = $('#empty'), status = $('#filter-status');
  function applyFilter(f) {
    var shown = 0;
    cards.forEach(function (c) {
      var match = f === 'all' || c.dataset.cat.split(' ').indexOf(f) > -1;
      c.hidden = !match;
      if (match) shown++;
    });
    chips.forEach(function (c) {
      var on = c.dataset.filter === f;
      c.classList.toggle('on', on);
      c.setAttribute('aria-pressed', String(on));
    });
    empty.hidden = shown > 0;
    status.textContent = 'Showing ' + shown + ' of ' + cards.length + ' projects.';
  }
  chips.forEach(function (c) { c.addEventListener('click', function () { applyFilter(c.dataset.filter); }); });
  $('#reset').addEventListener('click', function () { applyFilter('all'); });

  /* Open the case study that a link points to */
  function openCase() {
    var el = location.hash && $(location.hash);
    if (el && el.tagName === 'DETAILS') { el.open = true; el.scrollIntoView(); }
  }
  window.addEventListener('hashchange', openCase);
  openCase();

  /* Contact form (demonstration: nothing is sent) */
  var form = $('#form'), result = $('#result');
  if (location.protocol === 'file:') {
    $('#mode').textContent = 'This page was opened as a file, so email cannot be sent from it. Open the site with open_site.bat (or its online link) to use this form.';
  }
  var rules = {
    name: function (v) { return v ? '' : 'Enter your name.'; },
    email: function (v) {
      if (!v) return 'Enter your email address.';
      return /^[^\s@]+@[^\s@]+\.[^\s@]{2,}$/.test(v) ? '' : 'Enter a valid email address, for example name@example.com.';
    },
    subject: function (v) { return v ? '' : 'Enter a subject.'; },
    message: function (v) { return v.length >= 10 ? '' : 'Write a message of at least 10 characters.'; }
  };
  function check(id) {
    var f = form.elements[id], msg = rules[id](f.value.trim());
    $('#e-' + id).textContent = msg;
    if (msg) f.setAttribute('aria-invalid', 'true'); else f.removeAttribute('aria-invalid');
    return !msg;
  }
  Object.keys(rules).forEach(function (id) {
    form.elements[id].addEventListener('blur', function () { check(id); });
  });
  var MAIL_TO = 'sadiaaslam1236@gmail.com';
  function mailto() {
    var f = form.elements;
    return 'mailto:' + MAIL_TO + '?subject=' + encodeURIComponent(f.subject.value.trim()) +
      '&body=' + encodeURIComponent('From: ' + f.name.value.trim() + ' (' + f.email.value.trim() + ')\n\n' + f.message.value.trim());
  }
  function say(html) { result.innerHTML = html; }
  function esc(s) { var d = document.createElement('div'); d.textContent = s; return d.innerHTML; }
  function direct() { return '<a class="btn" href="' + mailto().replace(/"/g, '%22') + '">Email me directly instead</a>'; }

  /* 1. Email (main): sent from the browser through FormSubmit, no server or password needed */
  function sendEmail(p) {
    return fetch('https://formsubmit.co/ajax/' + MAIL_TO, {
      method: 'POST', headers: { 'Content-Type': 'application/json', 'Accept': 'application/json' },
      body: JSON.stringify({ name: p.name, email: p.email, _replyto: p.email, _subject: 'Portfolio message: ' + p.subject,
        subject: p.subject, message: p.message, _template: 'table', _honey: p.website })
    }).then(function (r) {
      return r.json().catch(function () { return {}; }).then(function (d) {
        return { ok: r.ok && (d.success === true || d.success === 'true'), note: String(d.message || ''), status: r.status };
      });
    }).catch(function () { return { ok: false, note: '' }; });
  }
  /* 2. Database (second): only when the page is served by the portfolio server */
  function saveCopy(p, emailed) {
    if (location.protocol !== 'http:' && location.protocol !== 'https:') return Promise.resolve(null);
    var body = Object.assign({ already_emailed: emailed }, p);
    return fetch('/api/contact', { method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify(body) })
      .then(function (r) { return r.json().then(function (d) { return { status: r.status, data: d }; }); })
      .catch(function () { return null; });
  }

  form.addEventListener('submit', function (e) {
    e.preventDefault();
    result.textContent = '';
    var bad = Object.keys(rules).filter(function (id) { return !check(id); });
    if (bad.length) { form.elements[bad[0]].focus(); return; }
    var btn = form.querySelector('button[type=submit]'), p = {};
    ['name', 'email', 'subject', 'message', 'website'].forEach(function (k) { p[k] = form.elements[k].value.trim(); });
    if (location.protocol === 'file:') {
      say('<p class="bad">Your message was <strong>not</strong> sent. This page was opened as a file, and the email service only accepts messages from a web address. Open the site with <b>open_site.bat</b> (or its online link) and try again.</p>' + direct());
      return;
    }
    btn.disabled = true; say('<p>Sending...</p>');
    sendEmail(p).then(function (em) {
      var needsActivation = /activat/i.test(em.note), emailed = em.ok && !needsActivation;
      return saveCopy(p, emailed).then(function (db) { return { em: em, db: db, emailed: emailed, act: needsActivation }; });
    }).then(function (r) {
      var saved = !!(r.db && r.db.status === 200 && r.db.data && r.db.data.saved);
      if (r.db && r.db.status === 422 && r.db.data.errors) {
        Object.keys(r.db.data.errors).forEach(function (k) { $('#e-' + k).textContent = r.db.data.errors[k]; form.elements[k].setAttribute('aria-invalid', 'true'); });
        say('<p class="bad">Please fix the highlighted fields.</p>');
      } else if (r.emailed) {
        say('<p class="ok">Thank you. Your message was emailed to me' + (saved ? ' and saved to my database' : '') + '.</p>'); form.reset();
      } else if (r.act) {
        say('<p class="bad">My email forwarding still needs a one-time activation, so your message may not have reached me yet.' + (saved ? ' It was saved to my database.' : '') + ' Please also email me directly.</p>' + direct());
      } else if (saved) {
        say('<p class="bad">Your message was saved to my database, but the email could not be sent.' + (r.em.note ? ' The email service said: ' + esc(r.em.note) : '') + '</p>' + direct());
      } else {
        say('<p class="bad">Your message was <strong>not</strong> sent.' + (r.em.note ? ' The email service said: ' + esc(r.em.note) : ' Please check your internet connection.') + '</p>' + direct());
      }
    }).then(function () { btn.disabled = false; });
  });

  /* Scroll progress bar */
  var bar = $('#progress');
  function progress() { var d = document.documentElement; bar.style.transform = 'scaleX(' + (d.scrollTop / ((d.scrollHeight - d.clientHeight) || 1)) + ')'; }
  window.addEventListener('scroll', progress, { passive: true }); progress();

  /* Reveal on scroll and count-up (skipped when the visitor prefers reduced motion) */
  var calm = window.matchMedia && matchMedia('(prefers-reduced-motion: reduce)').matches;
  if ('IntersectionObserver' in window && !calm) {
    var io = new IntersectionObserver(function (es) {
      es.forEach(function (e) {
        if (!e.isIntersecting) return;
        e.target.classList.add('in'); io.unobserve(e.target);
        (function (el) { setTimeout(function () { el.style.transitionDelay = ''; }, 1300); })(e.target);
      });
    }, { threshold: 0.1 });
    $$('.card,.stats li,.callout,.case,.road>li,.timeline>li,main section>h2,.filters').forEach(function (el) {
      var i = Array.prototype.indexOf.call(el.parentNode.children, el);
      el.style.transitionDelay = Math.min(i, 5) * 70 + 'ms';
      el.classList.add('reveal'); io.observe(el);
    });
    $$('.stats strong').forEach(function (el) {
      var t = el.textContent, n = parseFloat(t), dec = (t.split('.')[1] || '').length, start = null;
      if (!(n < 1000)) return;
      function step(ts) { start = start || ts; var p = Math.min((ts - start) / 1200, 1); el.textContent = (n * p).toFixed(dec); if (p < 1) requestAnimationFrame(step); }
      requestAnimationFrame(step);
    });
  }

  /* Typing line in the top section */
  var tp = $('#typed');
  if (tp && !calm) {
    var words = ['turning messy data into models', 'evaluating models honestly', 'learning deep learning with PyTorch', 'building projects I can explain'], wi = 0, ci = 0, del = false;
    (function tick() {
      var w = words[wi], t = del ? 28 : 55;
      ci += del ? -1 : 1; tp.textContent = w.slice(0, ci);
      if (!del && ci === w.length) { del = true; t = 1700; }
      else if (del && ci === 0) { del = false; wi = (wi + 1) % words.length; t = 400; }
      setTimeout(tick, t);
    })();
  }
})();
