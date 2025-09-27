<template>
  <section class="urgency">
    <div class="container">
      <h2>Don't Wait - Your Financial Future Starts Now</h2>
      <p>Join thousands of others who have transformed their financial lives</p>
      <div class="bottom-form">
        <OptInForm
          button-text="Secure My FREE Spot Now"
          source-form="bottom_form"
        />
      </div>
    </div>
  </section>
</template>

<script setup>
// No script logic needed - OptInForm handles everything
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

/* Form styles now handled by OptInForm component */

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