<template>
  <div v-if="visible" class="modal-overlay" @click="handleOverlayClick">
    <div class="modal-content" @click.stop>
      <div class="success-icon">✓</div>
      <h2>Welcome aboard, {{ name }}!</h2>
      <p>
        You're successfully registered for our Financial Planning Webinar.
        Check your email for confirmation details and webinar access link.
      </p>
      <button @click="closeModal" class="close-button">
        Close
      </button>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'

const props = defineProps({
  name: {
    type: String,
    required: true
  }
})

const emit = defineEmits(['close'])

const visible = ref(false)

const closeModal = () => {
  emit('close')
}

const handleOverlayClick = () => {
  closeModal()
}

onMounted(() => {
  visible.value = true
})
</script>

<style scoped>
.modal-overlay {
  position: fixed;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background: rgba(0, 0, 0, 0.5);
  display: flex;
  justify-content: center;
  align-items: center;
  z-index: 1000;
}

.modal-content {
  background: white;
  padding: 40px;
  border-radius: 15px;
  text-align: center;
  max-width: 500px;
  margin: 20px;
  box-shadow: 0 20px 40px rgba(0, 0, 0, 0.3);
}

.success-icon {
  font-size: 3rem;
  color: #10b981;
  margin-bottom: 20px;
}

.modal-content h2 {
  color: #1e3a8a;
  margin-bottom: 15px;
}

.modal-content p {
  color: #64748b;
  margin-bottom: 25px;
  line-height: 1.6;
}

.close-button {
  background: #1e3a8a;
  color: white;
  border: none;
  padding: 12px 30px;
  border-radius: 8px;
  cursor: pointer;
  font-size: 1rem;
  font-weight: bold;
  transition: background 0.3s ease;
}

.close-button:hover {
  background: #1e40af;
}
</style>