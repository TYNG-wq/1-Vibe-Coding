<template>
  <section class="benefits">
    <div class="container">
      <h2>Why Attend This Webinar?</h2>
      <div class="benefits-list">
        <div
          v-for="benefit in benefits"
          :key="benefit.id"
          class="benefit-item"
        >
          <span class="checkmark">✓</span>
          <p>{{ benefit.text }}</p>
        </div>
      </div>
    </div>
  </section>
</template>

<script setup>
const benefits = [
  {
    id: 1,
    text: 'Get a personalized financial planning roadmap'
  },
  {
    id: 2,
    text: 'Learn from certified financial planning experts'
  },
  {
    id: 3,
    text: 'Access to exclusive planning tools and templates'
  },
  {
    id: 4,
    text: 'Live Q&A session with financial advisors'
  }
]
</script>

<style scoped>
.benefits {
  padding: 80px 0;
  background: white;
}

.container {
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 20px;
}

.benefits h2 {
  text-align: center;
  font-size: 2.5rem;
  margin-bottom: 3rem;
  color: #1e3a8a;
}

.benefits-list {
  max-width: 600px;
  margin: 0 auto;
}

.benefit-item {
  display: flex;
  align-items: center;
  margin-bottom: 20px;
  padding: 15px;
  background: #f1f5f9;
  border-radius: 10px;
}

.checkmark {
  color: #10b981;
  font-size: 1.5rem;
  font-weight: bold;
  margin-right: 15px;
  min-width: 30px;
}

.benefit-item p {
  font-size: 1.1rem;
  color: #374151;
}

@media (max-width: 768px) {
  .benefits h2 {
    font-size: 2rem;
  }

  .container {
    padding: 0 15px;
  }
}

@media (max-width: 480px) {
  .benefits {
    padding: 60px 0;
  }
}
</style>