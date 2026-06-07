import { Controller } from "@hotwired/stimulus"
import Chart from "chart.js/auto"

export default class extends Controller {
  static values = {
    categories: Array,
    frequencies: Array,
    percentages: Array
  }

  connect() {
    new Chart(this.element.getContext("2d"), {
      type: 'bar',
      data: {
        labels: this.categoriesValue,
        datasets: [
          {
            label: 'Frequency',
            data: this.frequenciesValue,
            backgroundColor: '#3b82f6',
            yAxisID: 'yFrequencies'
          },
          {
            label: 'Cumulative %',
            data: this.percentagesValue,
            type: 'line',
            borderColor: '#ef4444',
            backgroundColor: '#ef4444',
            borderWidth: 2,
            pointRadius: 4,
            yAxisID: 'yPercentages'
          }
        ]
      },
      options: {
        responsive: true,
        scales: {
          yFrequencies: {
            type: 'linear',
            position: 'left',
            title: {
              display: true,
              text: 'Count'
            }
          },
          yPercentages: {
            type: 'linear',
            position: 'right',
            min: 0,
            max: 100,
            title: {
              display: true,
              text: 'Percentage (%)'
            },
            grid: {
              drawOnChartArea: false
            }
          }
        }
      }
    })
  }
}