// Tutorial functionality
document.addEventListener('DOMContentLoaded', function() {
    const overlay = document.getElementById('tutorial-overlay');
    const steps = document.querySelectorAll('.tutorial-step');
    const dots = document.querySelectorAll('.dot');
    const prevBtn = document.getElementById('prev-btn');
    const nextBtn = document.getElementById('next-btn');
    const skipBtn = document.getElementById('skip-tutorial');
    const startTutorialBtn = document.getElementById('start-tutorial-btn');
    
    let currentStep = 1;
    const totalSteps = steps.length;
    
    // Check if user has seen the tutorial
    const tutorialSeen = localStorage.getItem('disposablevm-tutorial-seen');
    
    if (tutorialSeen === 'true') {
        overlay.classList.add('hidden');
    }
    
    // Start tutorial button
    if (startTutorialBtn) {
        startTutorialBtn.addEventListener('click', function() {
            overlay.classList.remove('hidden');
            showStep(1);
        });
    }
    
    // Show specific step
    function showStep(stepNumber) {
        // Hide all steps
        steps.forEach(step => step.classList.remove('active'));
        dots.forEach(dot => dot.classList.remove('active'));
        
        // Show current step
        const currentStepEl = document.querySelector(`.tutorial-step[data-step="${stepNumber}"]`);
        const currentDot = document.querySelector(`.dot[data-step="${stepNumber}"]`);
        
        if (currentStepEl) currentStepEl.classList.add('active');
        if (currentDot) currentDot.classList.add('active');
        
        // Update buttons
        prevBtn.disabled = stepNumber === 1;
        
        if (stepNumber === totalSteps) {
            nextBtn.textContent = 'Start Hunting! 🎯';
        } else {
            nextBtn.textContent = 'Next →';
        }
        
        currentStep = stepNumber;
    }
    
    // Next button
    nextBtn.addEventListener('click', function() {
        if (currentStep < totalSteps) {
            showStep(currentStep + 1);
        } else {
            closeTutorial();
        }
    });
    
    // Previous button
    prevBtn.addEventListener('click', function() {
        if (currentStep > 1) {
            showStep(currentStep - 1);
        }
    });
    
    // Skip button
    skipBtn.addEventListener('click', function() {
        closeTutorial();
    });
    
    // Dot navigation
    dots.forEach(dot => {
        dot.addEventListener('click', function() {
            const step = parseInt(this.getAttribute('data-step'));
            showStep(step);
        });
    });
    
    // Close tutorial
    function closeTutorial() {
        overlay.classList.add('hidden');
        localStorage.setItem('disposablevm-tutorial-seen', 'true');
    }
    
    // Allow reopening tutorial
    window.reopenTutorial = function() {
        localStorage.removeItem('disposablevm-tutorial-seen');
        overlay.classList.remove('hidden');
        showStep(1);
    };
    
    // Keyboard navigation
    document.addEventListener('keydown', function(e) {
        if (overlay.classList.contains('hidden')) return;
        
        if (e.key === 'ArrowRight' && currentStep < totalSteps) {
            showStep(currentStep + 1);
        } else if (e.key === 'ArrowLeft' && currentStep > 1) {
            showStep(currentStep - 1);
        } else if (e.key === 'Escape') {
            closeTutorial();
        }
    });
});
