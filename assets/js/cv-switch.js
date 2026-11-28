// Switch between the academic CV and the industry résumé on the CV page (_pages/cv.md).
// Each option is a plain link to its PDF, so the page still works without JavaScript.
(function () {
  var options = document.querySelectorAll(".cv-switch__option");
  var frame = document.getElementById("cv-frame");
  var openLink = document.getElementById("cv-open");
  if (!frame || !options.length) return;

  function optionFor(version) {
    for (var i = 0; i < options.length; i++) {
      if (options[i].getAttribute("data-cv-version") === version) return options[i];
    }
    return null;
  }

  function show(version) {
    var chosen = optionFor(version);
    if (!chosen) return false;

    for (var i = 0; i < options.length; i++) {
      if (options[i] === chosen) {
        options[i].classList.add("is-active");
        options[i].setAttribute("aria-current", "true");
      } else {
        options[i].classList.remove("is-active");
        options[i].removeAttribute("aria-current");
      }
    }

    var url = chosen.getAttribute("href");
    if (frame.getAttribute("src") !== url) {
      // Swap the iframe instead of changing its src, so switching versions
      // does not add entries to the browser's back/forward history.
      var next = frame.cloneNode(false);
      next.setAttribute("src", url);
      frame.parentNode.replaceChild(next, frame);
      frame = next;
    }
    frame.setAttribute("title", chosen.textContent.replace(/^\s+|\s+$/g, "") + " (PDF)");
    if (openLink) openLink.setAttribute("href", url);
    return true;
  }

  function showFromHash() {
    show(window.location.hash.replace("#", ""));
  }

  for (var i = 0; i < options.length; i++) {
    options[i].addEventListener("click", function (event) {
      // Leave modified clicks alone (open in a new tab or window, download).
      if (event.button !== 0 || event.metaKey || event.ctrlKey || event.shiftKey || event.altKey) return;
      event.preventDefault();
      var version = this.getAttribute("data-cv-version");
      if (show(version) && window.history && window.history.replaceState) {
        window.history.replaceState(null, "", "#" + version);
      }
    });
  }

  showFromHash();
  window.addEventListener("hashchange", showFromHash);
})();
