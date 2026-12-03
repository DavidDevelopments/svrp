
function initializePracticalExam(data) {
    if (currentConfig && currentConfig.locale) {
        const locale = currentConfig.locale;
        $('.good-title').text(locale.chance || 'Chance');
        $('.time-title').text(locale.time || 'TIME');
        $('.checkpoint-title').text(locale.checkpoint || 'CHECKPOINT');
        $('.bad-title').text(locale.penalty || 'Penalty');
        $('.max-speed-title').text(locale.max_speed || 'MAX SPEED');
        $('.todo-title').text(locale.practical_exam || 'PRACTICAL EXAM');
        $('.todo-desc').text(locale.complete_tasks || 'Complete all tasks below to pass the practical exam.');

        $('.success-page .finish-title').text(locale.passed || 'PASSED');
        $('.fail-page .finish-title').text(locale.failed || 'FAILED');
        $('.finish-score').each(function () {
            const scoreText = $(this).html();
            $(this).html(scoreText.replace('Your score:', locale.your_score || 'Your score:'));
        });
        $('.success-page .finish-desc').text(locale.passed_desc || 'Congratulations! You have successfully completed the exam.');
        $('.fail-page .finish-desc').text(locale.failed_desc || 'You did not pass the exam. Please try again.');
        $('.finish-button').text(locale.close || 'CLOSE');
    }

    startPracticalExam(data.licenseType);

    if (data.speedLimit) {
        $('.max-speed-kmh').text(data.speedLimit + ' KM/H');
    }

    if (data.penaltyPoints !== undefined && data.maxPenaltyPoints) {
        updatePenaltyPoints(data.penaltyPoints, data.maxPenaltyPoints);
    }

    if (data.currentCheckpoint && data.totalCheckpoints) {
        updateCheckpoint(data.currentCheckpoint, data.totalCheckpoints);
    }

    if (data.timeLeft !== undefined) {
        updatePracticalTimer(data.timeLeft);
    }
}

function updatePenaltyPoints(current, max) {
    const goodCount = Math.max(0, max - current);
    $('.good-value').text(goodCount);

    $('.bad-value').text(current);
}

function updateCheckpoint(current, total) {
    $('.checkpoint-value-text').text(current + '/' + total);
}

function updatePracticalTimer(timeLeft) {
    const minutes = Math.floor(timeLeft / 60);
    const seconds = timeLeft % 60;
    const timeString = String(minutes).padStart(2, '0') + ':' + String(seconds).padStart(2, '0');

    $('.time-value-text').text(timeString);
}
