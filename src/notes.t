 <!--  NAVBAR  -->
    <header id="mainHeader" class="fixed top-0 left-0 w-full z-50 bg-transparent transition-all duration-300 ">
        <div class="max-w-7xl mx-auto  py-5 " id="navContainer">
            <div class="flex items-center justify-between ">
                <a href="index.html">
                    <img src="./img/logo.webp" alt="aha mooments logo" class=" w-[218px] h-[68.41px]  object-contain" /></a>

                <!-- Desktop Menu -->
                <nav class="hidden montserrat md:flex items-center text-[14px] font-medium" id="desktopNav">
                    <a href="#home" data-link="home" class="nav-link mr-5 Poppins font-medium text-[15px] text-white hover:text-[#f58f29]">Home</a>
                    <a href="#about" data-link="about"
                        class="nav-link mr-5 Poppins font-medium text-[15px] text-white hover:text-[#f58f29]">About</a>
                    <a href="#facili" data-link="video"
                        class="nav-link mr-5 Poppins font-medium text-[15px] text-white hover:text-[#f58f29]">Facilities</a>
                
                    <a href="#test" data-link="test"
                        class="nav-link mr-5 Poppins font-medium text-[15px] text-white hover:text-[#f58f29]">Products</a>
                    <a href="#keynotes" data-link="keynotes"
                        class="nav-link mr-5 Poppins font-medium text-[15px] text-white hover:text-[#f58f29]">Why Us</a>
                    <a href="#blogs" data-link="blogs"
                        class="nav-link mr-5 Poppins font-medium text-[15px] text-white hover:text-[#f58f29]">Contact</a>
                </nav>

                <!-- BTN -->

                <a href="javascript:void(0);" onclick="scrollToFooter()"
   class="relative bg-gradient-to-r from-[#F7991D] to-[#FECD19]  hover:bg-[#F7981D] overflow-hidden inline-flex items-center justify-center gap-2  rounded-full hover:text-white group h-[50px] w-[200px]">

  <!-- Button Text -->
  <span class="relative z-10 poppins text-sm transition-colors duration-300  group-hover:text-white text-[15px] font-medium">
      ENQUIRE NOW
  </span>

  <!-- SVG -->
  <i class="fa-solid fa-arrow-right-long group-hover:text-white w-[26px] poppins "></i>

</a>

                <!-- Hamburger -->
                <button id="menuBtn" class="md:hidden text-gray-700 text-2xl">
                    ☰
                </button>
            </div>
        </div>
        <script>
            function scrollToFooter() {
                const footer = document.getElementById("connect");
                footer.scrollIntoView({ behavior: "smooth" });
            }
        </script>

        <!-- Mobile Menu -->
        <div id="mobileMenu"
            class="hidden md:hidden montserrat absolute left-0 right-0 top-full w-full bg-white border-t px-6 py-6 space-y-4 text-[14px] font-medium text-end">
            <a href="#home" class="block Poppins font-medium text-[15px] text-[#f58f29] cursor-pointer">Home</a>
            <a href="#about" class="block Poppins font-medium text-[15px] text-white hover:text-[#f58f29] cursor-pointer">About</a>
            <a href="#video" class="block Poppins font-medium text-[15px] text-white hover:text-[#f58f29] cursor-pointer">Video</a>
            <a href="#who" class="block Poppins font-medium text-[15px] text-white hover:text-[#f58f29] cursor-pointer">Facilities</a>
            <a href="#test" class="block Poppins font-medium text-[15px] text-white hover:text-[#f58f29] cursor-pointer">Products</a>
            <a href="#keynotes" class="block Poppins font-medium text-[15px] text-white hover:text-[#f58f29] cursor-pointer">Why Us</a>
             <a href="#keynotes" class="block Poppins font-medium text-[15px] text-white hover:text-[#f58f29] cursor-pointer">Contact</a>
            

            
            <a href="javascript:void(0);" onclick="scrollToFooter()"
                class="block text-center bg-[#f58f29]  text-[16px] px-5 py-2 rounded-lg cursor-pointer">
                
            </a>
        </div>
    </header>
    <script>
        // =========================
        // NAVBAR SECTION
        // =========================
        const header = document.querySelector("header");
        const btn = document.getElementById("menuBtn");
        const menu = document.getElementById("mobileMenu");

        let lastScrollY = window.scrollY;

        // NAV LINKS
        const navLinks = document.querySelectorAll(".nav-link, #mobileMenu a");

        // SECTIONS FOR SCROLL SPY
        const sections = document.querySelectorAll("section[id]");

        // Smooth transition (only once)
        header.style.transition =
            "transform 0.3s ease, background-color 0.3s ease, box-shadow 0.3s ease";

        // =========================
        // SCROLL EVENT
        // =========================
        window.addEventListener("scroll", () => {
            const currentScrollY = window.scrollY;

            // ===== BACKGROUND CHANGE =====
            if (currentScrollY > 50) {
                header.classList.add("bg-white", "shadow-md");
            } else {
                header.classList.remove("bg-white", "shadow-md");
            }

            // ===== HIDE ON DOWN / SHOW ON UP =====
            if (currentScrollY > lastScrollY && currentScrollY > 80) {
                header.classList.add("-translate-y-full");
            } else {
                header.classList.remove("-translate-y-full");
            }

            lastScrollY = currentScrollY;
        });

        // =========================
        // MOBILE MENU TOGGLE
        // =========================
        btn.addEventListener("click", () => {
            menu.classList.toggle("hidden");

            // Always show navbar when menu opens
            header.classList.remove("-translate-y-full");
        });

        // =========================
        // SCROLL SPY
        // =========================
        const observerOptions = {
            root: null,
            rootMargin: "-50% 0px -50% 0px",
            threshold: 0,
        };

        const observer = new IntersectionObserver((entries) => {
            entries.forEach((entry) => {
                if (entry.isIntersecting) {
                    const id = entry.target.getAttribute("id");

                    navLinks.forEach((link) => {
                        const linkTarget =
                            link.dataset.link ||
                            link.getAttribute("href")?.replace("#", "");

                        if (linkTarget === id) {
                            link.classList.add("text-[#f58f29]");
                            link.classList.remove("text-gray-700");
                        } else {
                            link.classList.remove("text-[#f58f29]");
                            link.classList.add("text-gray-700");
                        }
                    });
                }
            });
        }, observerOptions);

        sections.forEach((section) => observer.observe(section));

        // =========================
        // SMOOTH SCROLL
        // =========================
        navLinks.forEach((link) => {
            link.addEventListener("click", (e) => {
                const href = link.getAttribute("href");
                if (!href || !href.startsWith("#")) return;

                e.preventDefault();

                const targetId = link.dataset.link || href.substring(1);
                const target = document.getElementById(targetId);
                if (!target) return;

                const headerHeight = header.offsetHeight;

                window.scrollTo({
                    top: target.offsetTop - headerHeight - 10,
                    behavior: "smooth",
                });

                if (!menu.classList.contains("hidden")) {
                    menu.classList.add("hidden");
                }
            });
        });
    </script>

















 <!--  NAVBAR  -->
  <header id="navbar"
  class=" bg-transparent fixed top-0 left-0 w-full z-50  border-b border-white/20 transition-transform duration-300 lg:px-0 md:px-0">

  <nav class="mx-auto h-[80px] bg-transparent backdrop-blur-md">
    <div class="mx-auto max-w-7xl px-2 sm:px-6 lg:px-14">
      <div class="relative flex h-20 items-center justify-between gap-2 ">

        <!-- Mobile menu button -->
        <div class="absolute inset-y-0 right-12 flex items-center lg:hidden">
          <button type="button"
            command="--toggle"
            commandfor="mobile-menu"
            class="relative inline-flex items-center justify-center rounded-md p-2 text-white hover:bg-white/10 focus:outline-none">
            
            <span class="sr-only">Open main menu</span>

            <!-- Hamburger -->
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
              class="size-8 in-aria-expanded:hidden">
              <path d="M3.75 6.75h16.5M3.75 12h16.5m-16.5 5.25h16.5"
                stroke-linecap="round" stroke-linejoin="round" />
            </svg>

            <!-- Close icon -->
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
              class="size-8 not-in-aria-expanded:hidden">
              <path d="M6 18 18 6M6 6l12 12"
                stroke-linecap="round" stroke-linejoin="round" />
            </svg>
          </button>
        </div>

        <!-- Logo + Desktop Menu -->
        <div class="flex flex-1 items-center sm:items-stretch sm:justify-start md:gap-14 lg:gap-28 nav-gap  md:px-0 px-2 h-13">
          <div class="flex justify-center items-center">
          <a href="./index.php" class="flex shrink-0 items-center">
            <img src="./img/logo.webp" alt="Company-logo" class="w-[218px] h-[68.41px]  object-contain " />
          </a>
          </div>

         <div class="hidden lg:block">
            <div class="flex space-x-2 items-center py-2">
              <a href="#home" class="px-3 py-2 text-sm font-medium text-white hover:bg-white/10 rounded-md">Home</a>
              <a href="#about" class="px-3 py-2 text-sm font-medium text-white hover:bg-white/10 rounded-md">About</a>
              <a href="#projects" class="px-3 py-2 text-sm font-medium text-white hover:bg-white/10 rounded-md ">facilities</a>
               <a href="#projects" class="px-3 py-2 text-sm font-medium text-white hover:bg-white/10 rounded-md ">Products</a>
                <a href="#projects" class="px-3 py-2 text-sm font-medium text-white hover:bg-white/10 rounded-md ">Why Us</a>
                <a href="#projects" class="px-3 py-2 text-sm font-medium text-white hover:bg-white/10 rounded-md ">Contact</a>
              
            </div>
          </div>
          <div class="hidden lg:flex items-center gap-4">
         

    <a href="#contact"
   class="relative bg-gradient-to-r from-[#90B636] to-[#5A7714]  hover:border-[#90B636] overflow-hidden inline-flex items-center gap-2 px-5 py-3 rounded-full text-white group">

  <!-- Sliding Background -->
  <span class="absolute inset-0 bg-white translate-x-[-100%] group-hover:translate-x-0 transition-transform duration-300 ease-out"></span>

  <!-- Button Text -->
  <span class="relative z-10 transition-colors duration-300 group-hover:text-black">
    Get In Touch
  </span>

 

</a>
        </div>
        </div>

     

      </div>
    </div>

    <!-- Mobile Menu -->
   <div id="mobile-menu" class="hidden lg:hidden bg-black/50">

      <div class="space-y-2 px-4 pt-2 pb-4 flex flex-col items-start">
        <a href="#home" class="block text-white py-2 px-4 ">HOME</a>
        <a href="#about" class="block text-white py-2 px-4">ABOUT</a>
        <a href="#projects" class="block text-white py-2 px-4">OUR PROJECTS</a>

        <!-- Mobile Get In Touch (VISIBLE NOW) -->
          <a href="#contact"
   class="relative bg-gradient-to-r from-[#90B636] to-[#5A7714] border border-transparent hover:border-[#90B636] overflow-hidden inline-flex items-center gap-2 px-5 py-2.5 rounded-full text-white group">

  <!-- Sliding Background -->
  <span class="absolute inset-0 bg-white translate-x-[-100%] group-hover:translate-x-0 transition-transform duration-300 ease-out"></span>

  <!-- Button Text -->
  <span class="relative z-10 transition-colors duration-300 group-hover:text-black">
    Get In Touch
  </span>

  <!-- SVG -->
  <svg xmlns="http://www.w3.org/2000/svg"
       fill="none"
       viewBox="0 0 24 24"
       stroke-width="2"
       stroke="currentColor"
       class="relative z-10 h-4 w-4 transition-colors duration-300 group-hover:text-black">
       
    <path stroke-linecap="round"
          stroke-linejoin="round"
          d="m4.5 19.5 15-15m0 0H8.25m11.25 0v11.25"/>
          
  </svg>

</a>
      </div>
    </div>

  </nav>
   <!-- Overlay -->
  <div 
    id="overlay"
    class="fixed inset-0 bg-black/50 bg-opacity-50 hidden transition-opacity duration-300">
  </div>

  <!-- Sidebar (Right Side) -->
  <div 
    id="sidebar"
    class="fixed overflow-y-auto top-0 right-0 h-full w-80 md:w-150 lg:w-150 md:px-8 px-2 py-2 bg-[#1C1C1D] shadow-lg transform translate-x-full transition-transform duration-300 ">

    <div class="p-5 flex justify-end items-center">
      <button id="closeBtn" class="text-white hover:bg-gray-500/50 text-xl py-2 px-3 rounded-full font-bold">✕</button>
    </div>

   <section>

<div class=" md:px-16 px-2">
  <h3 class="lg:text-4xl md:text-3xl text-2xl font-semibold text-white " data-aos="fade-up" data-aos-duration="1000">Powering Projects with Quality Materials</h3>
  <div class="grid grid-cols-3 md:gap-4 gap-2 mt-8">
 <div class="relative w-full ">

  <!-- Image -->
  <img 
    src="./images/sidebar-img1.webp" 
    alt="sidebar-img-1"
    class="w-full h-30 object-cover rounded-2xl"
  />

  <!-- Gradient Overlay -->
  <div class="absolute inset-0 bg-gradient-to-t from-black/80 via-black/40 to-transparent rounded-2xl"></div>

  <!-- Text -->
  <div class="absolute bottom-2 left-4 text-white">
    <h4 class="text-xs font-semibold leading-10px">Quarry Run Material</h4>
  </div>

</div>
     <div class="relative w-full ">

  <!-- Image -->
  <img 
    src="./images/sidebar-img-2.webp" 
    alt="sidebar-img-2"
    class="w-full h-30 object-cover rounded-2xl"
  />

  <!-- Gradient Overlay -->
  <div class="absolute inset-0 bg-gradient-to-t from-black/80 via-black/40 to-transparent rounded-2xl"></div>

  <!-- Text -->
  <div class="absolute bottom-2 left-4 text-white">
    <h4 class="text-xs font-semibold leading-[]">Sized Boulders</h4>
  </div>

</div>
  <div class="relative w-full ">

  <!-- Image -->
  <img 
    src="./images/sidebar-img3.webp" 
    alt="sidebar-img-3"
    class="w-full h-30 object-cover rounded-2xl"
  />

  <!-- Gradient Overlay -->
  <div class="absolute inset-0 bg-gradient-to-t from-black/80 via-black/40 to-transparent rounded-2xl"></div>

  <!-- Text -->
  <div class="absolute bottom-2 left-4 text-white">
    <h4 class="text-xs font-semibold leading-10px">Crushed Aggregates</h4>
  </div>

</div>
      <div class="relative w-full ">

  <!-- Image -->
  <img 
    src="./images/sidebar-img4.webp" 
    alt="sidebar-img-4"
    class="w-full h-30 object-cover rounded-2xl"
  />

  <!-- Gradient Overlay -->
  <div class="absolute inset-0 bg-gradient-to-t from-black/80 via-black/40 to-transparent rounded-2xl"></div>

  <!-- Text -->
  <div class="absolute bottom-2 left-4 text-white">
    <h4 class="text-xs font-semibold leading-10px">Oversized Crushed Aggregates</h4>
  </div>

</div>
       <div class="relative w-full ">

  <!-- Image -->
  <img 
    src="./images/sidebar-img-5.webp" 
    alt="sidebar-img-5"
    class="w-full h-30 object-cover rounded-2xl"
  />

  <!-- Gradient Overlay -->
  <div class="absolute inset-0 bg-gradient-to-t from-black/80 via-black/40 to-transparent rounded-2xl"></div>

  <!-- Text -->
  <div class="absolute bottom-2 left-4 text-white">
    <h4 class="text-xs font-semibold leading-10px">Granular Sub-base</h4>
  </div>

</div>
    <div class="relative w-full ">

  <!-- Image -->
  <img 
    src="./images/sidebar-img-6.webp" 
    alt="sidebar-img-6"
    class="w-full h-30 object-cover rounded-2xl"
  />

  <!-- Gradient Overlay -->
  <div class="absolute inset-0 bg-gradient-to-t from-black/80 via-black/40 to-transparent rounded-2xl"></div>

  <!-- Text -->
  <div class="absolute bottom-2 left-4 text-white">
    <h4 class="text-xs font-semibold leading-10px">Roadbase</h4>
  </div>

</div>
     <div class="relative w-full ">

  <!-- Image -->
  <img 
    src="./images/sidebar-img-7.webp" 
    alt="sidebar-img-7"
    class="w-full h-30 object-cover rounded-2xl"
  />

  <!-- Gradient Overlay -->
  <div class="absolute inset-0 bg-gradient-to-t from-black/80 via-black/40 to-transparent rounded-2xl"></div>

  <!-- Text -->
  <div class="absolute bottom-2 left-4 text-white">
    <h4 class="text-xs font-semibold leading-10px">Crushed Sand</h4>
  </div>

</div>
     <div class="relative w-full ">

  <!-- Image -->
  <img 
    src="./images/sidebar-img-8.webp" 
    alt="sidebar-img-8"
    class="w-full h-30 object-cover rounded-2xl"
  />

  <!-- Gradient Overlay -->
  <div class="absolute inset-0 bg-gradient-to-t from-black/80 via-black/40 to-transparent rounded-2xl"></div>

  <!-- Text -->
  <div class="absolute bottom-2 left-4 text-white">
    <h4 class="text-xs font-semibold leading-10px">Murrum Soil</h4>
  </div>

</div>
<div class="relative w-full ">

  <!-- Image -->
  <img 
    src="./images/sidebar-img-9.webp" 
    alt="sidebar-img-9"
    class="w-full h-30 object-cover rounded-2xl"
  />

  <!-- Gradient Overlay -->
  <div class="absolute inset-0 bg-gradient-to-t from-black/80 via-black/40 to-transparent rounded-2xl"></div>

  <!-- Text -->
  <div class="absolute bottom-2 left-4 text-white">
    <h4 class="text-xs font-semibold leading-10px">Silica Dust</h4>
  </div>

</div>
  </div>
  <div class="flex gap-6 mt-8 mb-10">
    <div class="text-white text-sm">
        <h6 class="font-semibold mb-2">Support</h6>
        <a href="tel:+91-8886469747" class="text-[#9AC13B]">+91-8886469747</a>
        <a href="mailto:sales@ecorocktek.com" class="mt-2">sales@ecorocktek.com</a>
        <!-- social-media -->
        <div class="mt-4 flex gap-2">
            <a href="" class=" border border-white hover:border hover:border-[#9AC13B] text-white hover:text-[#9AC13B] h-7 w-7 inline-flex justify-center items-center rounded-full border border-[#273518]"><i class="  fa-brands fa-facebook-f"></i></a>
            <a href="" class="border border-white hover:border hover:border-[#9AC13B] text-white hover:text-[#9AC13B] h-7 w-7 inline-flex justify-center items-center rounded-full border border-[#273518]"><i class="fa-brands fa-twitter"></i></a>
            <a href="" class="border border-white hover:border hover:border-[#9AC13B] text-white hover:text-[#9AC13B] h-7 w-7 rounded-full inline-flex justify-center items-center  border border-[#273518]"><i class=" fa-brands fa-linkedin-in"></i></a>
            <a href="" class="border border-white hover:border hover:border-[#9AC13B] text-white hover:text-[#9AC13B] h-7 w-7 inline-flex justify-center items-center  rounded-full border border-[#273518]"><i class="fa-brands fa-whatsapp"></i></a>
        </div>
    </div>
    <div class="text-white text-sm">
        <h6 class="font-semibold mb-2">Address</h6>
        <p>Deulgaon Village, Armori Tehsil, Gadchiroli District, Maharashtra</p>
    </div>
  </div>
</div>
  </div>


  </div>



</header>




<script>
  let lastScrollTop = 0;
  const navbar = document.getElementById("navbar");

  window.addEventListener("scroll", function () {
    let scrollTop = window.pageYOffset || document.documentElement.scrollTop;

    // 🔹 Change background when scrolling
    if (scrollTop > 50) {
      navbar.classList.add("bg-black/50", "shadow-md");
      navbar.classList.remove("bg-transparent");
      navbar.classList.add("text-black/50");
      navbar.classList.remove("text-black/50");
    } else {
      navbar.classList.remove("bg-black/50", "shadow-md");
      navbar.classList.add("bg-transparent");
      navbar.classList.remove("text-black/50");
      navbar.classList.add("text-white");
    }

    // 🔹 Hide on scroll down
    if (scrollTop > lastScrollTop) {
      navbar.classList.add("-translate-y-full");
    } else {
      navbar.classList.remove("-translate-y-full");
    }

    lastScrollTop = scrollTop <= 0 ? 0 : scrollTop;
  });
</script>
   
<script>
  const button = document.querySelector('button[commandfor="mobile-menu"]');
  const menu = document.getElementById('mobile-menu');
  const menuLinks = menu.querySelectorAll('a[href^="#"]');

  // Toggle mobile menu
  button.addEventListener('click', () => {
    menu.classList.toggle('hidden');
    button.setAttribute(
      'aria-expanded',
      button.getAttribute('aria-expanded') === 'true' ? 'false' : 'true'
    );
  });

  // Close menu + smooth scroll when clicking link
  menuLinks.forEach(link => {
    link.addEventListener('click', function (e) {
      e.preventDefault();

      const targetId = this.getAttribute('href').substring(1);
      const targetSection = document.getElementById(targetId);

      if (targetSection) {
        targetSection.scrollIntoView({
          behavior: 'smooth'
        });
      }

      // Close menu
      menu.classList.add('hidden');
      button.setAttribute('aria-expanded', 'false');
    });
  });
</script>





    <!-- WHY CHOOSE US -->
<section class="relative py-20 lg:py-28 bg-cover bg-center"
style="background-image: url('./img/whyus.webp'); background-size: cover;">

  <!-- Dark Overlay -->
  <div class="absolute inset-0 bg-black/10"></div>

  <div class="relative z-10 max-w-[1400px] mx-auto px-6 lg:px-16 text-white">

    <!-- Heading -->
    <div class="text-center text1 max-w-4xl mx-auto mb-16">
      <p class="text-[#F7941D] font-medium uppercase tracking-widest text-sm mb-4 transition duration-300 bg-gradient-to-r from-[#F7941D] to-[#FFD119] bg-clip-text text-transparent">
       04 Why Choose Us
      </p>

      <h2 class="text-3xl md:text-4xl lg:text-5xl text1 font-semibold leading-tight mb-6">
        Transforming Raw Stone <br class="hidden md:block">
        into Reliable Industrial Solutions
      </h2>

      <p class="text-[#FFFFFF] text1 text-sm font-normal md:text-base">
        Backed by technical expertise and operational excellence,
        UNIVERSAL delivers materials you can count on.
      </p>
    </div>

    <!-- Features -->
    <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 lg:grid-cols-6 gap-10 lg:gap-6 text-center lg:text-left">

      <!-- Item1-->
      <div class="relative lg:pr-6 lg:border-r lg:border-dashed lg:border-gray-500">
        <div class="flex justify-center lg:justify-start mb-4">
          <div class="w-6 h-6 p-2 flex items-center justify-center border-2 border-[#F7941D] rounded-full text-[#F7941D]">
            <i class="fa-solid fa-check"></i>
          </div>
        </div>
        <p class="text-sm leading-6 text1 font-normal text-[16px]">
          State-of-the-art crushing & screening plant
        </p>
      </div>

      <!-- Item2 -->
      <div class="relative lg:pr-6 lg:border-r lg:border-dashed lg:border-gray-500">
        <div class="flex justify-center lg:justify-start mb-4">
          <div class="w-6 h-6 p-2 flex items-center justify-center border-2 border-[#F7941D] rounded-full text-[#F7941D]">
            <i class="fa-solid fa-check"></i>
          </div>
        </div>
        <p class="text-sm leading-6 text1 font-normal text-[16px]">
          Strategic location with rail & highway connectivity
        </p>
      </div>

      <!-- Item3 -->
        <div class="relative lg:pr-6 lg:border-r lg:border-dashed lg:border-gray-500">
        <div class="flex justify-center lg:justify-start mb-4">
          <div class="w-6 h-6 p-2 flex items-center justify-center border-2 border-[#F7941D] rounded-full text-[#F7941D]">
            <i class="fa-solid fa-check"></i>
          </div>
        </div>
        <p class="text-sm leading-6 text1 font-normal text-[16px]">
         Environment-compliant operations & dust control
        </p>
      </div>

      <!-- Item4 -->
      <div class="relative lg:pr-6 lg:border-r lg:border-dashed lg:border-gray-500">
        <div class="flex justify-center lg:justify-start mb-4">
          <div class="w-6 h-6 p-2 flex items-center justify-center border-2 border-[#F7941D] rounded-full text-[#F7941D]">
            <i class="fa-solid fa-check"></i>
          </div>
        </div>
        <p class="text-sm leading-6 text1 font-normal text-[16px]">
         Consistent quality with strict grading standards
        </p>
      </div>

      <!-- Item5 -->
       <div class="relative lg:pr-6 lg:border-r lg:border-dashed lg:border-gray-500">
        <div class="flex justify-center lg:justify-start mb-4">
          <div class="w-6 h-6 p-2 flex items-center justify-center border-2 border-[#F7941D] rounded-full text-[#F7941D]">
            <i class="fa-solid fa-check"></i>
          </div>
        </div>
        <p class="text-sm leading-6 text1 font-normal text-[16px]">
          Experienced team of mining & engineering professionals
        </p>
      </div>

      <!-- Item6 -->
      <div class="relative lg:pr-6 lg:border-dashed lg:border-gray-500">
        <div class="flex justify-center lg:justify-start mb-4">
          <div class="w-6 h-6 p-2 flex items-center justify-center border-2 border-[#F7941D] rounded-full text-[#F7941D]">
            <i class="fa-solid fa-check"></i>
          </div>
        </div>
        <p class="text-sm leading-6 text1 font-normal text-[16px]">
          Scalable production to meet bulk demand
        </p>
      </div>

    </div>

  </div>

</section>
