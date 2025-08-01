<!doctype html>
<html lang="id">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <script src="https://cdn.tailwindcss.com"></script>
  <link href="{{ asset('css/output.css') }}" rel="stylesheet">
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700;800&display=swap" rel="stylesheet"/>

  <!-- SweetAlert2 CDN -->
  <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

  <style>
    .swal2-confirm {
      background-color: #d33 !important;
      color: #fff !important;
      border: none !important;
    }
    .swal2-cancel {
      background-color: #6b7280 !important;
      color: #fff !important;
      border: none !important;
    }
  </style>
</head>

<body class="font-poppins text-[#0A090B]">
<section id="content" class="flex">

  <!-- SIDEBAR -->
  <div id="sidebar" class="w-[270px] flex flex-col shrink-0 min-h-screen justify-between p-[30px] border-r border-[#EEEEEE] bg-[#FBFBFB]">
    <div class="w-full flex flex-col gap-[30px]">
      <a href="{{ route('dashboard.courses.index') }}" class="flex items-center justify-center">
        <img src="{{ asset('/images/logo/logo_sekolah.png') }}" alt="logo">
      </a>
      <ul class="flex flex-col gap-3">
        <li><h3 class="font-bold text-xs text-[#A5ABB2]">MENU</h3></li>
        <li>
          <a href="{{ route('dashboard') }}" class="p-[10px_16px] flex items-center gap-[14px] rounded-full h-11 hover:bg-[#047333]">
            <div><img src="{{ asset('/images/icons/home-hashtag.svg') }}" alt="icon"></div>
            <p class="font-semibold hover:text-white">Dashboard</p>
          </a>
        </li>
        <li>
          <a href="" class="p-[10px_16px] flex items-center gap-[14px] rounded-full h-11 bg-[#01923F] hover:bg-[#047333]">
            <div><img src="{{ asset('/images/icons/note-favorite.svg') }}" alt="icon"></div>
            <p class="font-semibold text-white hover:text-white">Ujian</p>
          </a>
        </li>
        {{-- <li>
          <a href="{{route('dashboard.students.index')}}" class="p-[10px_16px] flex items-center gap-[14px] rounded-full h-11 hover:bg-[#047333]">
            <div><img src="{{ asset('/images/icons/note-favorite.svg') }}" alt="icon"></div>
            <p class="font-semibold hover:text-white">Siswa</p>
          </a>
        </li> --}}
      </ul>
      <ul class="flex flex-col gap-3">
        <li><h3 class="font-bold text-xs text-[#A5ABB2]">OTHERS</h3></li>
        <li>
          <a href="{{ route('profile.index') }}" class="p-[10px_16px] flex items-center gap-[14px] rounded-full h-11 hover:bg-[#047333]">
            <div><img src="{{ asset('images/icons/setting-2.svg') }}" alt="icon"></div>
            <p class="font-semibold hover:text-white">Setting Profile</p>
          </a>
        </li>
        <li>
          <form method="POST" action="{{ route('logout') }}">
            @csrf
            <button type="submit" class="w-full p-[10px_16px] flex items-center gap-[14px] rounded-full h-11 hover:bg-[#047333]">
              <div><img src="{{ asset('/images/icons/security-safe.svg') }}" alt="icon"></div>
              <p class="font-semibold hover:text-white">Logout</p>
            </button>
          </form>
        </li>
      </ul>
    </div>
  </div>

  <!-- CONTENT -->
  <div id="menu-content" class="flex flex-col w-full pb-[30px]">
    <!-- NAV -->
    <div class="nav flex justify-between p-5 border-b border-[#EEEEEE]">
      <form class="search flex items-center w-[400px] h-[52px] p-[10px_16px] rounded-full border border-[#EEEEEE]">
        <input type="text" class="font-semibold placeholder:text-[#7F8190] w-full outline-none" placeholder="Cari" name="search">
        <button type="submit" class="ml-[10px] w-8 h-8 flex items-center justify-center">
          <img src="{{ asset('images/icons/icon-search.svg') }}" alt="icon">
        </button>
      </form>
      <div class="flex items-center gap-[30px]">
        <a href="" class="w-[46px] h-[46px] flex items-center justify-center rounded-full border border-[#EEEEEE]">
          <img src="{{ asset('/images/icons/notification.svg') }}" alt="icon">
        </a>
        <div class="h-[46px] w-[1px] border border-[#EEEEEE]"></div>
        <div class="flex items-center gap-3">
          <div class="flex flex-col text-right">
            <p class="font-semibold">{{ Auth::user()->name }}</p>
          </div>
          <a href="{{ route('profile.index') }}" class="w-[46px] h-[46px]">
            <img src="{{ asset('images/icons/icon-profile.svg') }}" alt="photo">
          </a>
        </div>
      </div>
    </div>

    <!-- PAGE HEADER -->
    <div class="flex flex-col px-5 mt-5">
      <div class="flex justify-between items-center">
        <div class="flex flex-col gap-1">
          <p class="font-extrabold text-[30px] leading-[45px]">Kelola Ujian Siswa</p>
          <p class="text-[#7F8190]">Memberikan pengalaman terbaik untuk mendukung siswa-siswa unggul</p>
        </div>
        <a href="{{ route('dashboard.courses.create') }}" class="h-[52px] p-[14px_20px] bg-[#01923F] 
        rounded-full font-bold text-white transition-all duration-300 hover:shadow-[0_2px_10px_0_#047333]">
        Tambah Ujian Baru</a>
      </div>
    </div>

    <!-- COURSE LIST -->
    <div class="course-list-container flex flex-col px-5 mt-[30px] gap-[30px]">
      <div class="course-list-header flex justify-between pb-4 pr-10 border-b border-[#EEEEEE]">
        <div class="w-[300px] text-[#7F8190]">Mata Pelajaran</div>
        <div class="w-[150px] text-center text-[#7F8190]">Tanggal Buat</div>
        <div class="w-[170px] text-center text-[#7F8190]">Kelas</div>
        <div class="w-[170px] text-center text-[#7F8190]">Durasi</div>
        <div class="w-[120px] text-center text-[#7F8190]">Action</div>
      </div>

      @forelse($courses as $course)
      <div class="flex justify-between pr-10">
        <div class="w-[300px] flex items-center gap-4">
          <p class="font-bold text-lg">{{ $course->name }}</p>
        </div>
        <div class="w-[150px] flex items-center justify-center font-semibold">{{ $course->created_at->format('d M Y') }}</div>
        <div class="w-[170px] flex items-center justify-center">
          <span class="px-4 py-2 rounded-full bg-[#FFF2E6] font-bold text-sm text-[#F6770B]">{{ $course->category->name }}</span>
        </div>
        <div class="w-[170px] flex items-center justify-center">
          <span class="px-4 py-2 rounded-full bg-[#FFF2E6] font-bold text-sm text-[#F6770B]">90 Menit</span>
        </div>
        <div class="w-[120px] flex items-center justify-center relative">
          <!-- BUTTON -->
          <button onclick="toggleDropdown(this)" class="w-[120px] h-[41px] px-4 border border-[#EEEEEE] rounded-full flex justify-between items-center text-sm font-bold">
            Menu
            <img src="{{ asset('/images/icons/arrow-down.svg') }}" alt="icon">
          </button>
          <!-- DROPDOWN -->
          <div class="dropdown-content hidden absolute top-[50px] w-[140px] p-3 bg-white flex flex-col gap-2 border border-[#EEEEEE] rounded-[12px] shadow-md z-20">
            <a href="{{ route('dashboard.courses.show', $course) }}" class="text-sm font-bold">Buat Soal</a>
            <a href="{{route('dashboard.course.course_students.index', $course)}}" class="text-sm font-bold">Siswa</a>
            <a href="{{ route('dashboard.courses.edit', $course) }}" class="text-sm font-bold">Edit Ujian</a>
            <form method="POST" action="{{ route('dashboard.courses.destroy', $course) }}">
              @csrf
              @method('DELETE')
              <button type="button" onclick="confirmDelete(this)" class="text-sm font-bold text-[#FD445E]">Hapus Ujian</button>
            </form>
          </div>
        </div>
      </div>
      @empty
      @endforelse

    </div>
  </div>
</section>

<script>
  function toggleDropdown(button) {
    const dropdown = button.nextElementSibling;
    // Tutup dropdown lain
    document.querySelectorAll('.dropdown-content').forEach(d => d.classList.add('hidden'));
    dropdown.classList.toggle('hidden');
  }

  document.addEventListener('click', e => {
    if (!e.target.closest('button[onclick^="toggleDropdown"]') && !e.target.closest('.dropdown-content')) {
      document.querySelectorAll('.dropdown-content').forEach(d => d.classList.add('hidden'));
    }
  });

  function confirmDelete(button) {
    const dropdown = button.closest('.dropdown-content');
    Swal.fire({
      title: 'Apakah Anda yakin?',
      text: 'Data akan dihapus permanen!',
      icon: 'warning',
      showCancelButton: true,
      confirmButtonText: 'Ya, hapus!',
      cancelButtonText: 'Batal',
    }).then(result => {
      if (result.isConfirmed) {
        button.closest('form').submit();
      } else {
        dropdown.classList.add('hidden');
      }
    });
  }
</script>

</body>
</html>
