document.addEventListener('DOMContentLoaded', function() {
    const mobileMenuBtn = document.querySelector('.mobile-menu-btn');
    const navLinks = document.querySelector('.nav-links');
    const navLinksItems = document.querySelectorAll('.nav-link');
    
    mobileMenuBtn.addEventListener('click', function() {
        navLinks.classList.toggle('show');
    });
    
    navLinksItems.forEach(link => {
        link.addEventListener('click', function() {
            navLinksItems.forEach(item => item.classList.remove('active'));
            this.classList.add('active');
            
            if (navLinks.classList.contains('show')) {
                navLinks.classList.remove('show');
            }
        });
        
        if (window.location.pathname === link.getAttribute('href')) {
            link.classList.add('active');
        }
    });
});