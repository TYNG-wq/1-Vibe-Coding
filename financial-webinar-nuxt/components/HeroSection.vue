<template>
  <section class="hero">
    <div class="container">
      <div class="hero-content">
        <h1>Master Your Financial Future</h1>
        <p class="hero-subtitle">Join our exclusive webinar and discover the 3 pillars of comprehensive financial planning</p>
        <div class="cta-section">
          <OptInForm
            button-text="Reserve My Spot - FREE"
            source-form="hero_form"
          />
          <p class="form-note">Limited seats available • No credit card required</p>
        </div>
      </div>
    </div>
  </section>
</template>

<script setup>
// No script logic needed - OptInForm handles everything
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

/* Form styles now handled by OptInForm component */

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