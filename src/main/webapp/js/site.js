(function ($) {
    "use strict";

    function validateContactForm() {
        var $form = $("#contactForm");
        if (!$form.length) {
            return;
        }

        var $success = $("#contactSuccess");

        function setInvalid($field, isInvalid) {
            if (isInvalid) {
                $field.addClass("is-invalid");
            } else {
                $field.removeClass("is-invalid");
            }
        }

        $form.on("submit", function (event) {
            event.preventDefault();
            $success.removeClass("show");

            var $name = $("#contactFullName");
            var $email = $("#contactEmail");
            var $phone = $("#contactPhone");
            var $demand = $("#contactDemand");
            var $message = $("#contactMessage");

            var name = $.trim($name.val());
            var email = $.trim($email.val());
            var phone = $.trim($phone.val());
            var demand = $.trim($demand.val());
            var message = $.trim($message.val());

            var emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            var phonePattern = /^\d{9,11}$/;

            var invalidName = name.length === 0;
            var invalidEmail = !emailPattern.test(email);
            var invalidPhone = !phonePattern.test(phone);
            var invalidDemand = demand.length === 0;
            var invalidMessage = message.length === 0;

            setInvalid($name, invalidName);
            setInvalid($email, invalidEmail);
            setInvalid($phone, invalidPhone);
            setInvalid($demand, invalidDemand);
            setInvalid($message, invalidMessage);

            if (invalidName || invalidEmail || invalidPhone || invalidDemand || invalidMessage) {
                return;
            }

            $success.addClass("show");
            this.reset();
        });
    }

    function enhanceHeaderOnScroll() {
        var $header = $(".site-header");
        if (!$header.length) {
            return;
        }

        function toggleHeaderState() {
            if ($(window).scrollTop() > 8) {
                $header.addClass("is-scrolled");
            } else {
                $header.removeClass("is-scrolled");
            }
        }

        toggleHeaderState();
        $(window).on("scroll", toggleHeaderState);
    }

    function setupRevealOnScroll() {
        var selectors = ".section-heading, .property-card, .feature-box, .cta-panel";
        var elements = document.querySelectorAll(selectors);

        if (!elements.length) {
            return;
        }

        elements.forEach(function (el) {
            el.classList.add("reveal-on-scroll");
        });

        if (!("IntersectionObserver" in window)) {
            elements.forEach(function (el) {
                el.classList.add("is-visible");
            });
            return;
        }

        var observer = new IntersectionObserver(function (entries, io) {
            entries.forEach(function (entry) {
                if (entry.isIntersecting) {
                    entry.target.classList.add("is-visible");
                    io.unobserve(entry.target);
                }
            });
        }, {
            threshold: 0.14,
            rootMargin: "0px 0px -20px 0px"
        });

        elements.forEach(function (el) {
            observer.observe(el);
        });
    }

    function setupClickableCards() {
        var cards = document.querySelectorAll(".property-card[data-card-href], .property-card-link[href]");
        if (!cards.length) {
            return;
        }

        function isInteractiveTarget(target, card) {
            if (!target || target === card) {
                return false;
            }
            return !!target.closest("a, button, input, select, textarea, label");
        }

        cards.forEach(function (card) {
            var href = card.getAttribute("data-card-href") || card.getAttribute("href");
            if (!href) {
                return;
            }

            card.addEventListener("click", function (event) {
                if (isInteractiveTarget(event.target, card)) {
                    return;
                }
                if (event.target && event.target.closest("a") && card.tagName.toLowerCase() === "a") {
                    return;
                }
                window.location.href = href;
            });

            card.addEventListener("keydown", function (event) {
                if (event.key === "Enter" || event.key === " ") {
                    event.preventDefault();
                    window.location.href = href;
                }
            });
        });
    }

    $(document).ready(function () {
        validateContactForm();
        enhanceHeaderOnScroll();
        setupRevealOnScroll();
        setupClickableCards();
    });
})(jQuery);
