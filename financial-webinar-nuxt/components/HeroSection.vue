<template>
  <section class="hero">
    <div class="container">
      <div class="hero-content">
        <h1>Master Your Financial Future</h1>
        <p class="hero-subtitle">Join our exclusive webinar and discover the 3 pillars of comprehensive financial planning</p>
        <div class="cta-section">
          <form class="signup-form" @submit.prevent="submitForm">
            <input
              v-model="formData.name"
              type="text"
              placeholder="Your Name"
              required
            >
            <input
              v-model="formData.email"
              type="email"
              placeholder="Your Email"
              required
            >
            <button type="submit" class="cta-button" :disabled="isSubmitting">
              {{ isSubmitting ? 'Registering...' : 'Reserve My Spot - FREE' }}
            </button>
          </form>
          <p class="form-note">Limited seats available • No credit card required</p>
        </div>
      </div>
    </div>
  </section>
</template>

<script setup>
import { ref, reactive } from 'vue'

const emit = defineEmits(['signup'])

const isSubmitting = ref(false)
const formData = reactive({
  name: '',
  email: ''
})

const isValidEmail = (email) => {
  const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/
  return emailRegex.test(email)
}

const submitForm = async () => {
  if (!formData.name.trim() || !formData.email.trim()) {
    alert('Please fill in all fields')
    return
  }

  if (!isValidEmail(formData.email)) {
    alert('Please enter a valid email address')
    return
  }

  isSubmitting.value = true

  // Simulate form submission
  setTimeout(() => {
    emit('signup', { ...formData })

    // Reset form
    formData.name = ''
    formData.email = ''
    isSubmitting.value = false
  }, 1500)
}
</script>

<style scoped>
.hero {
  background: linear-gradient(135deg, #1e3a8a 0%, #3b82f6 100%);
  color: white;
  padding: 80px 0;
  text-align: center;
}

.container {
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 20px;
}

.hero h1 {
  font-size: 3rem;
  margin-bottom: 1rem;
  font-weight: bold;
}

.hero-subtitle {
  font-size: 1.25rem;
  margin-bottom: 2rem;
  opacity: 0.9;
}

.signup-form {
  display: flex;
  flex-direction: column;
  gap: 15px;
  max-width: 400px;
  margin: 0 auto;
}

.signup-form input {
  padding: 15px;
  font-size: 1rem;
  border: none;
  border-radius: 8px;
  outline: none;
}

.cta-button {
  background: #f59e0b;
  color: white;
  padding: 15px 30px;
  font-size: 1.1rem;
  font-weight: bold;
  border: none;
  border-radius: 8px;
  cursor: pointer;
  transition: background 0.3s ease;
}

.cta-button:hover:not(:disabled) {
  background: #d97706;
}

.cta-button:disabled {
  opacity: 0.7;
  cursor: not-allowed;
}

.form-note {
  font-size: 0.9rem;
  margin-top: 10px;
  opacity: 0.8;
}

@media (max-width: 768px) {
  .hero h1 {
    font-size: 2rem;
  }

  .hero-subtitle {
    font-size: 1rem;
  }

  .signup-form {
    max-width: 300px;
  }

  .container {
    padding: 0 15px;
  }
}

@media (max-width: 480px) {
  .hero {
    padding: 60px 0;
  }
}
</style>