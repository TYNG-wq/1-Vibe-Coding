document.addEventListener('DOMContentLoaded', function() {
    const forms = document.querySelectorAll('.signup-form');

    forms.forEach(form => {
        form.addEventListener('submit', function(e) {
            e.preventDefault();

            const nameInput = form.querySelector('input[type="text"]');
            const emailInput = form.querySelector('input[type="email"]');
            const button = form.querySelector('.cta-button');

            const name = nameInput.value.trim();
            const email = emailInput.value.trim();

            if (!name || !email) {
                alert('Please fill in all fields');
                return;
            }

            if (!isValidEmail(email)) {
                alert('Please enter a valid email address');
                return;
            }

            // Store original button text
            const originalText = button.textContent;

            // Show loading state
            button.textContent = 'Registering...';
            button.disabled = true;

            // Simulate form submission
            setTimeout(() => {
                // Show success message
                showSuccessMessage(name);

                // Reset form
                form.reset();

                // Reset button
                button.textContent = originalText;
                button.disabled = false;
            }, 1500);
        });
    });

    function isValidEmail(email) {
        const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        return emailRegex.test(email);
    }

    function showSuccessMessage(name) {
        // Create success modal
        const modal = document.createElement('div');
        modal.style.cssText = `
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.5);
            display: flex;
            justify-content: center;
            align-items: center;
            z-index: 1000;
        `;

        const modalContent = document.createElement('div');
        modalContent.style.cssText = `
            background: white;
            padding: 40px;
            border-radius: 15px;
            text-align: center;
            max-width: 500px;
            margin: 20px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.3);
        `;

        modalContent.innerHTML = `
            <div style="font-size: 3rem; color: #10b981; margin-bottom: 20px;">✓</div>
            <h2 style="color: #1e3a8a; margin-bottom: 15px;">Welcome aboard, ${name}!</h2>
            <p style="color: #64748b; margin-bottom: 25px; line-height: 1.6;">
                You're successfully registered for our Financial Planning Webinar.
                Check your email for confirmation details and webinar access link.
            </p>
            <button onclick="this.parentElement.parentElement.remove()" style="
                background: #1e3a8a;
                color: white;
                border: none;
                padding: 12px 30px;
                border-radius: 8px;
                cursor: pointer;
                font-size: 1rem;
                font-weight: bold;
            ">Close</button>
        `;

        modal.appendChild(modalContent);
        document.body.appendChild(modal);

        // Remove modal when clicking outside
        modal.addEventListener('click', function(e) {
            if (e.target === modal) {
                modal.remove();
            }
        });
    }

    // Add scroll animation for better user experience
    const observerOptions = {
        threshold: 0.1,
        rootMargin: '0px 0px -50px 0px'
    };

    const observer = new IntersectionObserver(function(entries) {
        entries.forEach(entry => {
            if (entry.isIntersecting) {
                entry.target.style.opacity = '1';
                entry.target.style.transform = 'translateY(0)';
            }
        });
    }, observerOptions);

    // Observe all pillar cards for animation
    document.querySelectorAll('.pillar-card').forEach(card => {
        card.style.opacity = '0';
        card.style.transform = 'translateY(30px)';
        card.style.transition = 'opacity 0.6s ease, transform 0.6s ease';
        observer.observe(card);
    });
});