// Counter state
let counter = 0;

// Color change state
let colorIndex = 0;
const colors = [
    'linear-gradient(135deg, #667eea 0%, #764ba2 100%)',
    'linear-gradient(135deg, #f093fb 0%, #f5576c 100%)',
    'linear-gradient(135deg, #4facfe 0%, #00f2fe 100%)',
    'linear-gradient(135deg, #43e97b 0%, #38f9d7 100%)',
    'linear-gradient(135deg, #fa709a 0%, #fee140 100%)'
];

// Initialize
document.addEventListener('DOMContentLoaded', function() {
    // Display system information
    updateSystemInfo();

    // Set up event listeners
    setupEventListeners();
});

function updateSystemInfo() {
    const userAgent = document.getElementById('user-agent');
    const platform = document.getElementById('platform');
    const timestamp = document.getElementById('timestamp');

    if (userAgent) {
        userAgent.textContent = `User Agent: ${navigator.userAgent}`;
    }

    if (platform) {
        platform.textContent = `Platform: ${navigator.platform}`;
    }

    if (timestamp) {
        const now = new Date();
        timestamp.textContent = `Loaded at: ${now.toLocaleString('zh-CN')}`;
    }
}

function setupEventListeners() {
    // Alert button
    const btnAlert = document.getElementById('btn-alert');
    if (btnAlert) {
        btnAlert.addEventListener('click', function() {
            alert('这是一个 Ultralight 应用！\n\n使用 HTML、CSS 和 JavaScript 构建的跨平台桌面应用。');
        });
    }

    // Change color button
    const btnChangeColor = document.getElementById('btn-change-color');
    if (btnChangeColor) {
        btnChangeColor.addEventListener('click', function() {
            colorIndex = (colorIndex + 1) % colors.length;
            document.body.style.background = colors[colorIndex];

            // Add a visual feedback
            btnChangeColor.textContent = '颜色已改变！';
            setTimeout(() => {
                btnChangeColor.textContent = '改变颜色';
            }, 1000);
        });
    }

    // Counter button
    const btnCounter = document.getElementById('btn-counter');
    const counterDisplay = document.getElementById('counter');
    if (btnCounter && counterDisplay) {
        btnCounter.addEventListener('click', function() {
            counter++;
            counterDisplay.textContent = counter;

            // Add animation effect
            counterDisplay.style.transform = 'scale(1.3)';
            setTimeout(() => {
                counterDisplay.style.transform = 'scale(1)';
            }, 200);
        });
    }
}

// Add some interactive effects
document.addEventListener('mousemove', function(e) {
    // Create subtle parallax effect on features
    const features = document.querySelectorAll('.feature');
    features.forEach(feature => {
        const rect = feature.getBoundingClientRect();
        const x = e.clientX - rect.left - rect.width / 2;
        const y = e.clientY - rect.top - rect.height / 2;

        const moveX = x * 0.01;
        const moveY = y * 0.01;

        feature.style.transform = `translateY(-5px) rotateX(${moveY}deg) rotateY(${moveX}deg)`;
    });
});

// Console welcome message
console.log('%c欢迎使用 Ultralight！', 'color: #667eea; font-size: 24px; font-weight: bold;');
console.log('%c这是一个跨平台桌面应用示例', 'color: #764ba2; font-size: 14px;');
