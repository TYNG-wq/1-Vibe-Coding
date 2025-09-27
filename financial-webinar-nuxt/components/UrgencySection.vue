<template>
  <section class="urgency">
    <div class="container">
      <h2>Don't Wait - Your Financial Future Starts Now</h2>
      <p>Join thousands of others who have transformed their financial lives</p>
      <form class="signup-form bottom-form" @submit.prevent="submitForm">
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
          {{ isSubmitting ? 'Registering...' : 'Secure My FREE Spot Now' }}
        </button>
      </form>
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
.urgency {
  background: linear-gradient(135deg, #dc2626 0%, #ef4444 100%);
  color: white;
  padding: 80px 0;
  text-align: center;
}

.container {
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 20px;
}

.urgency h2 {
  font-size: 2.5rem;
  margin-bottom: 1rem;
}

.urgency p {
  font-size: 1.25rem;
  margin-bottom: 2rem;
  opacity: 0.9;
}

.bottom-form {
  max-width: 400px;
  margin: 0 auto;
}

.signup-form {
  display: flex;
  flex-direction: column;
  gap: 15px;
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

@media (max-width: 768px) {
  .urgency h2 {
    font-size: 2rem;
  }

  .signup-form {
    max-width: 300px;
  }

  .container {
    padding: 0 15px;
  }
}

@media (max-width: 480px) {
  .urgency {
    padding: 60px 0;
  }
}
</style>