/**
 * VegHub Home Page - js/home.js
 * Vanilla JavaScript only (no libraries/frameworks).
 *
 * Features implemented:
 *  1. Preloader / loading animation
 *  2. Sticky navbar that turns solid on scroll
 *  3. Mobile hamburger menu toggle
 *  4. Smooth scrolling for in-page anchor links
 *  5. Scroll reveal animations (IntersectionObserver)
 *  6. Animated number counters ("Why Choose VegHub" stats)
 *  7. Auto-rotating testimonial slider with clickable dots
 *  8. Button ripple effect
 *  9. Scroll-to-top button
 * 10. Disabling "Add to Cart" for placeholder items when the
 *     database was unreachable (fallback sample data, menuId = 0)
 */

document.addEventListener('DOMContentLoaded', function () {

    /* ---------------------------------------------------------------
       1. PRELOADER
    --------------------------------------------------------------- */
    var preloader = document.getElementById('preloader');
    window.addEventListener('load', function () {
        if (preloader) {
            setTimeout(function () {
                preloader.classList.add('loaded');
            }, 400);
        }
    });
    // Safety net: hide preloader even if the "load" event is delayed
    setTimeout(function () {
        if (preloader) preloader.classList.add('loaded');
    }, 3500);

    /* ---------------------------------------------------------------
       2. STICKY NAVBAR ON SCROLL
    --------------------------------------------------------------- */
    var navbar = document.getElementById('mainNavbar');

    function handleNavbarScroll() {
        if (!navbar) return;
        if (window.scrollY > 60) {
            navbar.classList.add('scrolled');
        } else {
            navbar.classList.remove('scrolled');
        }
    }
    handleNavbarScroll();
    window.addEventListener('scroll', handleNavbarScroll);

    /* ---------------------------------------------------------------
       3. MOBILE NAV TOGGLE
    --------------------------------------------------------------- */
    var navToggle = document.getElementById('navToggle');
    var navLinks = document.getElementById('navLinks');

    if (navToggle && navLinks) {
        navToggle.addEventListener('click', function () {
            navLinks.classList.toggle('active');
        });

        // Close the mobile menu whenever a nav link is tapped
        navLinks.querySelectorAll('a').forEach(function (link) {
            link.addEventListener('click', function () {
                navLinks.classList.remove('active');
            });
        });
    }

    /* ---------------------------------------------------------------
       4. SMOOTH SCROLL FOR ANCHOR LINKS
    --------------------------------------------------------------- */
    document.querySelectorAll('a[href^="#"]').forEach(function (anchor) {
        anchor.addEventListener('click', function (e) {
            var targetId = this.getAttribute('href');
            if (targetId.length > 1) {
                var target = document.querySelector(targetId);
                if (target) {
                    e.preventDefault();
                    var navbarHeight = navbar ? navbar.offsetHeight : 0;
                    var top = target.getBoundingClientRect().top + window.pageYOffset - navbarHeight + 1;
                    window.scrollTo({ top: top, behavior: 'smooth' });
                }
            }
        });
    });

    /* ---------------------------------------------------------------
       5. SCROLL REVEAL ANIMATIONS
    --------------------------------------------------------------- */
    var revealItems = document.querySelectorAll('.reveal');

    if ('IntersectionObserver' in window) {
        var revealObserver = new IntersectionObserver(function (entries, observer) {
            entries.forEach(function (entry) {
                if (entry.isIntersecting) {
                    entry.target.classList.add('active');
                    observer.unobserve(entry.target);
                }
            });
        }, { threshold: 0.15 });

        revealItems.forEach(function (item, index) {
            item.style.transitionDelay = (index % 4) * 0.08 + 's';
            revealObserver.observe(item);
        });
    } else {
        // Fallback: show everything immediately on unsupported browsers
        revealItems.forEach(function (item) {
            item.classList.add('active');
        });
    }

    /* ---------------------------------------------------------------
       6. ANIMATED COUNTERS
    --------------------------------------------------------------- */
    var counters = document.querySelectorAll('.counter');

    function animateCounter(el) {
        var target = parseInt(el.getAttribute('data-target'), 10) || 0;
        var duration = 1600;
        var startTime = null;

        function step(timestamp) {
            if (!startTime) startTime = timestamp;
            var progress = Math.min((timestamp - startTime) / duration, 1);
            // Ease-out for a natural "settling" feel
            var eased = 1 - Math.pow(1 - progress, 3);
            var value = Math.floor(eased * target);
            el.textContent = value.toLocaleString('en-IN');

            if (progress < 1) {
                window.requestAnimationFrame(step);
            } else {
                el.textContent = target.toLocaleString('en-IN');
            }
        }
        window.requestAnimationFrame(step);
    }

    if (counters.length && 'IntersectionObserver' in window) {
        var counterObserver = new IntersectionObserver(function (entries, observer) {
            entries.forEach(function (entry) {
                if (entry.isIntersecting) {
                    animateCounter(entry.target);
                    observer.unobserve(entry.target);
                }
            });
        }, { threshold: 0.4 });

        counters.forEach(function (counter) {
            counterObserver.observe(counter);
        });
    } else {
        counters.forEach(animateCounter);
    }

    /* ---------------------------------------------------------------
       7. TESTIMONIAL SLIDER (auto-slide + dots)
    --------------------------------------------------------------- */
    var track = document.getElementById('testimonialTrack');
    var dotsWrap = document.getElementById('sliderDots');

    if (track && dotsWrap) {
        var slides = track.children;
        var slideCount = slides.length;
        var current = 0;
        var autoSlideTimer;

        for (var i = 0; i < slideCount; i++) {
            var dot = document.createElement('span');
            dot.className = 'dot' + (i === 0 ? ' active' : '');
            dot.setAttribute('data-index', i);
            dot.addEventListener('click', function () {
                goToSlide(parseInt(this.getAttribute('data-index'), 10));
                restartAutoSlide();
            });
            dotsWrap.appendChild(dot);
        }

        var dots = dotsWrap.querySelectorAll('.dot');

        function goToSlide(index) {
            current = (index + slideCount) % slideCount;
            track.style.transform = 'translateX(-' + (current * 100) + '%)';
            dots.forEach(function (d, idx) {
                d.classList.toggle('active', idx === current);
            });
        }

        function nextSlide() {
            goToSlide(current + 1);
        }

        function restartAutoSlide() {
            clearInterval(autoSlideTimer);
            autoSlideTimer = setInterval(nextSlide, 5000);
        }

        restartAutoSlide();
    }

    /* ---------------------------------------------------------------
       8. BUTTON RIPPLE EFFECT
    --------------------------------------------------------------- */
    document.querySelectorAll('.ripple').forEach(function (btn) {
        btn.addEventListener('click', function (e) {
            var rect = btn.getBoundingClientRect();
            var ripple = document.createElement('span');
            var size = Math.max(rect.width, rect.height);

            ripple.className = 'ripple-effect';
            ripple.style.width = ripple.style.height = size + 'px';
            ripple.style.left = (e.clientX - rect.left - size / 2) + 'px';
            ripple.style.top = (e.clientY - rect.top - size / 2) + 'px';

            btn.style.position = btn.style.position || 'relative';
            btn.appendChild(ripple);

            setTimeout(function () {
                ripple.remove();
            }, 650);
        });
    });

    /* ---------------------------------------------------------------
       9. SCROLL TO TOP BUTTON
    --------------------------------------------------------------- */
    var scrollTopBtn = document.getElementById('scrollTopBtn');

    if (scrollTopBtn) {
        window.addEventListener('scroll', function () {
            if (window.scrollY > 500) {
                scrollTopBtn.classList.add('show');
            } else {
                scrollTopBtn.classList.remove('show');
            }
        });

        scrollTopBtn.addEventListener('click', function () {
            window.scrollTo({ top: 0, behavior: 'smooth' });
        });
    }

    /* ---------------------------------------------------------------
       10. GUARD "ADD TO CART" FOR FALLBACK SAMPLE DISHES (menuId = 0)
       This only triggers if the database was unreachable and index.jsp
       fell back to in-memory sample dishes for display purposes.
    --------------------------------------------------------------- */
    document.querySelectorAll('.btn-cart').forEach(function (btn) {
        if (btn.getAttribute('data-menu-id') === '0') {
            btn.addEventListener('click', function (e) {
                e.preventDefault();
                alert('This dish is shown as a sample. Please browse a restaurant\'s live menu to add real items to your cart.');
            });
        }
    });

});
