/// Draw charts when page provides statsData variable
function drawCharts(statsData) {
  try {
    // Pie chart for complaint status
    var ctx = document.getElementById('statusPie');
    if (ctx) {
      new Chart(ctx.getContext('2d'), {
        type: 'pie',
        data: {
          labels: ['Pending', 'In Progress', 'Resolved'],
          datasets: [{
            data: [statsData.pending || 0, statsData.progress || 0, statsData.resolved || 0],
            backgroundColor: ['#ffc107', '#0dcaf0', '#198754']
          }]
        },
        options: {
          responsive: true,
          maintainAspectRatio: false
        }
      });
    }

    // Optional: Add more charts if statsData.monthly exists
    // e.g., bar chart for monthly complaints
    if (statsData.monthly && document.getElementById('monthlyBar')) {
      new Chart(document.getElementById('monthlyBar').getContext('2d'), {
        type: 'bar',
        data: {
          labels: statsData.monthly.map(m => m.month),
          datasets: [{
            label: 'Complaints',
            data: statsData.monthly.map(m => m.count),
            backgroundColor: '#0d6efd'
          }]
        },
        options: { responsive: true, maintainAspectRatio: false }
      });
    }

  } catch (e) {
    console.error('Error drawing charts:', e);
  }
}
