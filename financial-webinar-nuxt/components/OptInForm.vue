<template>
  <form @submit.prevent="handleSubmit" class="signup-form" :class="{ 'submitting': isSubmitting }">
    <input
      v-model="form.name"
      type="text"
      placeholder="Your Name"
      required
      :disabled="isSubmitting"
    />
    <input
      v-model="form.email"
      type="email"
      placeholder="Your Email"
      required
      :disabled="isSubmitting"
    />
    <button type="submit" class="cta-button" :disabled="isSubmitting">
      {{ isSubmitting ? 'Reserving...' : buttonText }}
    </button>

    <!-- Success Message -->
    <div v-if="showSuccess" class="message success-message">
      ✅ Success! Your spot is reserved. Check your email for details.
    </div>

    <!-- Error Message -->
    <div v-if="showError" class="message error-message">
      ❌ {{ errorMessage }}
    </div>
  </form>
</template>

<script setup lang="ts">
interface Props {
  buttonText?: string
  sourceForm?: string
}

const props = withDefaults(defineProps<Props>(), {
  buttonText: 'Reserve My Spot - FREE',
  sourceForm: 'landing_page'
})

const supabase = useSupabase()

const form = reactive({
  name: '',
  email: ''
})

const isSubmitting = ref(false)
const showSuccess = ref(false)
const showError = ref(false)
const errorMessage = ref('')

const handleSubmit = async () => {
  if (isSubmitting.value) return

  isSubmitting.value = true
  showSuccess.value = false
  showError.value = false
  errorMessage.value = ''

  try {
    const { data, error } = await supabase
      .from('webinar_opt_ins')
      .insert({
        name: form.name.trim(),
        email: form.email.trim().toLowerCase(),
        source_form: props.sourceForm
      })

    if (error) {
      if (error.code === '23505') {
        errorMessage.value = 'This email is already registered!'
      } else {
        errorMessage.value = 'Something went wrong. Please try again.'
      }
      showError.value = true
    } else {
      showSuccess.value = true
      form.name = ''
      form.email = ''
    }
  } catch (err) {
    errorMessage.value = 'Network error. Please check your connection and try again.'
    showError.value = true
  } finally {
    isSubmitting.value = false
  }
}
</script>

<style scoped>
.signup-form {
  display: flex;
  flex-direction: column;
  gap: 1rem;
  max-width: 400px;
  margin: 0 auto;
}

.signup-form input {
  padding: 1rem;
  border: 2px solid #e5e7eb;
  border-radius: 8px;
  font-size: 1rem;
  transition: border-color 0.3s ease;
}

.signup-form input:focus {
  outline: none;
  border-color: #3b82f6;
}

.signup-form input:disabled {
  background-color: #f9fafb;
  cursor: not-allowed;
}

.cta-button {
  background: linear-gradient(135deg, #3b82f6, #1d4ed8);
  color: white;
  padding: 1rem 2rem;
  border: none;
  border-radius: 8px;
  font-size: 1.1rem;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s ease;
}

.cta-button:hover:not(:disabled) {
  background: linear-gradient(135deg, #2563eb, #1e40af);
  transform: translateY(-2px);
}

.cta-button:disabled {
  background: #9ca3af;
  cursor: not-allowed;
  transform: none;
}

.submitting {
  opacity: 0.8;
}

.message {
  padding: 0.75rem;
  border-radius: 6px;
  font-size: 0.9rem;
  font-weight: 500;
  margin-top: 0.5rem;
}

.success-message {
  background-color: #dcfce7;
  color: #166534;
  border: 1px solid #bbf7d0;
}

.error-message {
  background-color: #fef2f2;
  color: #dc2626;
  border: 1px solid #fecaca;
}

@media (max-width: 768px) {
  .signup-form {
    max-width: 100%;
  }
}
</style>