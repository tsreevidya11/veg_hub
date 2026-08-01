/**
 * VegHub Client Side Validation and Helper Utilities
 */
document.addEventListener('DOMContentLoaded', () => {
    
    // 1. Password mismatch validation for register form
    const registerForm = document.querySelector('form[action="register"]');
    if (registerForm) {
        registerForm.addEventListener('submit', (e) => {
            const password = document.getElementById('password').value;
            const confirmPassword = document.getElementById('confirmPassword').value;
            const phone = document.getElementById('phone').value;
            const errorDiv = document.getElementById('message-box');

            if (password !== confirmPassword) {
                e.preventDefault();
                showErrorMessage(errorDiv, "Passwords do not match!");
                return;
            }

            if (phone && !/^\d{10}$/.test(phone.replace(/[\s-]/g, ''))) {
                e.preventDefault();
                showErrorMessage(errorDiv, "Please enter a valid 10-digit phone number.");
                return;
            }
        });
    }

    // 2. Profile form confirmation and check
    const profileForm = document.querySelector('form[action="profile"]');
    if (profileForm) {
        profileForm.addEventListener('submit', (e) => {
            const phoneField = profileForm.querySelector('input[name="phone"]');
            const errorDiv = document.getElementById('message-box') || document.querySelector('.alert-error');
            
            if (phoneField && phoneField.value) {
                const cleanPhone = phoneField.value.replace(/[\s-]/g, '');
                if (!/^\d{10}$/.test(cleanPhone)) {
                    e.preventDefault();
                    if (errorDiv) {
                        showErrorMessage(errorDiv, "Please enter a valid 10-digit phone number.");
                    } else {
                        alert("Please enter a valid 10-digit phone number.");
                    }
                }
            }
        });
    }
});

function showErrorMessage(element, message) {
    if (element) {
        element.textContent = message;
        element.className = 'msg msg-error';
        element.style.display = 'block';
        element.scrollIntoView({ behavior: 'smooth', block: 'center' });
    } else {
        alert(message);
    }
}
