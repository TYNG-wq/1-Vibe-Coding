<template>
  <section class="webinar-details">
    <div class="container">
      <h2>What You'll Learn</h2>
      <div class="pillars-grid">
        <div
          v-for="pillar in pillars"
          :key="pillar.id"
          class="pillar-card"
          :class="{ 'animate-in': isVisible }"
        >
          <div class="pillar-icon">{{ pillar.icon }}</div>
          <h3>{{ pillar.title }}</h3>
          <p>{{ pillar.description }}</p>
        </div>
      </div>
    </div>
  </section>
</template>

<script setup>
import { ref, onMounted } from 'vue'

const isVisible = ref(false)

const pillars = [
  {
    id: 1,
    icon: '🛡️',
    title: 'Wealth Protection',
    description: 'Learn how to safeguard your assets against unexpected events, market volatility, and economic uncertainties. Discover insurance strategies, emergency funds, and risk management techniques.'
  },
  {
    id: 2,
    icon: '📈',
    title: 'Wealth Accumulation',
    description: 'Master proven strategies to grow your wealth through smart investments, retirement planning, and compound interest. Build a diversified portfolio that works for your goals.'
  },
  {
    id: 3,
    icon: '🎯',
    title: 'Wealth Distribution',
    description: 'Plan for the efficient transfer of your wealth to future generations. Learn about estate planning, tax optimization, and legacy preservation strategies.'
  }
]

onMounted(() => {
  const observer = new IntersectionObserver(
    (entries) => {
      entries.forEach(entry => {
        if (entry.isIntersecting) {
          isVisible.value = true
        }
      })
    },
    { threshold: 0.1, rootMargin: '0px 0px -50px 0px' }
  )

  const section = document.querySelector('.webinar-details')
  if (section) {
    observer.observe(section)
  }
})
</script>

<style scoped>
.webinar-details {
  padding: 80px 0;
  background: #f8fafc;
}

.container {
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 20px;
}

.webinar-details h2 {
  text-align: center;
  font-size: 2.5rem;
  margin-bottom: 3rem;
  color: #1e3a8a;
}

.pillars-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 30px;
  margin-top: 2rem;
}

.pillar-card {
  background: white;
  padding: 30px;
  border-radius: 15px;
  text-align: center;
  box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
  transition: transform 0.3s ease, opacity 0.6s ease;
  opacity: 0;
  transform: translateY(30px);
}

.pillar-card.animate-in {
  opacity: 1;
  transform: translateY(0);
}

.pillar-card:hover {
  transform: translateY(-5px);
}

.pillar-icon {
  font-size: 3rem;
  margin-bottom: 1rem;
}

.pillar-card h3 {
  font-size: 1.5rem;
  margin-bottom: 1rem;
  color: #1e3a8a;
}

.pillar-card p {
  color: #64748b;
  line-height: 1.8;
}

@media (max-width: 768px) {
  .pillars-grid {
    grid-template-columns: 1fr;
    gap: 20px;
  }

  .webinar-details h2 {
    font-size: 2rem;
  }

  .container {
    padding: 0 15px;
  }
}

@media (max-width: 480px) {
  .webinar-details {
    padding: 60px 0;
  }

  .pillar-card {
    padding: 20px;
  }
}
</style>