<html>
  <head>
    <link href="style.css" rel="stylesheet">
    <style>
    body {
  background-image: url("images/cityhome.png");
  background-repeat: no-repeat;
  background-size: cover;
  background-position: center;
  margin: 0;
  font-family: 'Segoe UI', sans-serif;
}

.about-wrapper {
  max-width: 1000px;
  margin: 60px auto;
  padding: 40px;
  background: rgba(0, 0, 0, 0.45); /* darker background */
  backdrop-filter: blur(18px); /* stronger blur */
  -webkit-backdrop-filter: blur(18px); /* Safari support */
  border-radius: 16px;
  box-shadow: 0 8px 32px rgba(0, 0, 0, 0.5);
  color: #f0f0f0; /* brighter text */
  animation: fadeIn 1s ease-in;
}

.about-wrapper h2 {
  text-align: center;
  color: #fff;
  margin-bottom: 20px;
  font-size: 30px;
  background: rgba(255, 255, 255, 0.15);
  padding: 10px 20px;
  border-radius: 20px;
  display: inline-block;
}

.about-wrapper h3 {
  margin-top: 30px;
  font-size: 22px;
  color: #ffd700; /* gold shade for headings */
}

.about-wrapper p {
  line-height: 1.8;
  font-size: 18px;
  text-align: justify;
  color: #e6e6e6;
}

.about-wrapper ul {
  padding-left: 20px;
  font-size: 17px;
  line-height: 1.6;
  color: #ddd;
}

@keyframes fadeIn {
  from { opacity: 0; transform: translateY(30px); }
  to { opacity: 1; transform: translateY(0); }
}

    </style>
  </head>

  <body>
    <div>
      <%@include file="header.jsp"%>
    </div>

    <div class="about-wrapper">
      <h2>About Job4Sure</h2>

      <p>
        Welcome to <strong>Job4Sure</strong>, your trusted platform for finding reliable help with everyday tasks and jobs.
      </p>

      <p>
        We believe everyone deserves access to convenient, affordable, and high-quality services. That's why we created Job4Sure ?
        a platform that connects people who need help with those who can provide it.
        Our mission is to empower individuals to outsource tasks and jobs to trusted and skilled taskers in their neighborhood.
      </p>

      <h3>How It Works</h3>
      <ul>
        <li>Post a job or task you need help with</li>
        <li>Get matched with a reliable and skilled tasker</li>
        <li>Agree on terms and pricing</li>
        <li>Tasker completes the job</li>
        <li>Pay securely through our platform</li>
      </ul>

      <h3>Our Values</h3>
      <ul>
        <li><strong>Trust:</strong> We prioritize user verification and ratings to ensure safety and trust</li>
        <li><strong>Convenience:</strong> Easily post jobs and get matched quickly</li>
        <li><strong>Quality:</strong> Only skilled, reliable taskers on our platform</li>
        <li><strong>Community:</strong> We foster a network of support and collaboration</li>
      </ul>
    </div>
  </body>
</html>
