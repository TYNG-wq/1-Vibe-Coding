<template>
  <div>
    <NavBar />
    <HeroSection @signup="handleSignup" />
    <WebinarDetails />
    <BenefitsSection />
    <UrgencySection @signup="handleSignup" />
    <FooterSection />
    <SuccessModal v-if="showModal" :name="userName" @close="closeModal" />
  </div>
</template>

<script setup>
import { ref } from 'vue'

const showModal = ref(false)
const userName = ref('')

const handleSignup = (formData) => {
  userName.value = formData.name
  showModal.value = true
}

const closeModal = () => {
  showModal.value = false
  userName.value = ''
}

useHead({
  title: 'Master Your Financial Future - Free Webinar',
  meta: [
    { name: 'description', content: 'Join our exclusive webinar and discover the 3 pillars of comprehensive financial planning' },
    { name: 'viewport', content: 'width=device-width, initial-scale=1.0' }
  ]
})
</script>