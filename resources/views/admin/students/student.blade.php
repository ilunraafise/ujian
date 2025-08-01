<!DOCTYPE html>
<html lang="id">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <script src="https://cdn.tailwindcss.com"></script>
  <link href="{{ asset('css/output.css') }}" rel="stylesheet">
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700;800&display=swap" rel="stylesheet"/>
</head>

<body class="font-poppins text-[#0A090B]">

  <section id="content" class="flex min-h-screen">

    <!-- SIDEBAR -->
    <div id="sidebar" class="w-[270px] flex flex-col shrink-0 justify-between p-[30px] border-r border-[#EEEEEE] bg-[#FBFBFB]">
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
            <a href="{{route('dashboard.courses.index')}}" class="p-[10px_16px] flex items-center gap-[14px] rounded-full h-11 hover:bg-[#047333]">
              <div><img src="{{ asset('/images/icons/note-favorite.svg') }}" alt="icon"></div>
              <p class="font-semibold hover:text-white">Ujian</p>
            </a>
          </li>
          <li>
            <a href="{{route('dashboard.students.index')}}" class="p-[10px_16px] flex items-center gap-[14px] rounded-full h-11 bg-[#01923F] hover:bg-[#047333]">
              <div><img src="{{ asset('/images/icons/note-favorite.svg') }}" alt="icon"></div>
              <p class="font-semibold text-white hover:text-white">Siswa</p>
            </a>
          </li>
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

    <!-- MAIN CONTENT -->
    <main class="flex-1 p-8 bg-gray-100">
      <div class="max-w-6xl mx-auto bg-white p-6 rounded shadow">
        <h1 class="text-3xl font-bold mb-6">Data Siswa</h1>
      <div class="flex flex-col md:flex-row md:items-center md:justify-between gap-4 mb-4">

        <!-- Kiri: Filter Kelas -->
        <form method="GET" action="{{ route('dashboard.students.index') }}" class="flex items-center gap-2">
          <label for="class" class="text-sm font-semibold">Filter Kelas:</label>
          <select name="class" id="class" onchange="this.form.submit()" class="border-gray-300 rounded px-3 py-2">
            <option value="">Semua</option>
            @for($i = 1; $i <= 6; $i++)
              <option value="{{ $i }}" {{ request('class') == $i ? 'selected' : '' }}>Kelas {{ $i }}</option>
            @endfor
          </select>
        </form>

        <!-- Tengah: Search -->
        <form method="GET" action="{{ route('dashboard.students.index') }}" class="flex items-center gap-2">
          <input 
            type="text"
            name="search"
            placeholder="Cari nama/email..."
            value="{{ request('search') }}"
            class="border-gray-300 rounded px-3 py-2 w-60"
          >
          <button type="submit" class="bg-blue-600 hover:bg-blue-700 text-white px-4 py-2 rounded">
            Cari
          </button>
        </form>

        <!-- Kanan: Export -->
        <form method="GET" action="{{ route('dashboard.students.export') }}">
          <input type="hidden" name="class" value="{{ request('class') }}">
          <input type="hidden" name="search" value="{{ request('search') }}">
          <button type="submit" class="bg-green-600 hover:bg-green-700 text-white px-4 py-2 rounded">
            Export Excel
          </button>
        </form>

      </div>


        <table class="min-w-full bg-white border border-gray-200">
          <thead class="bg-gray-100">
            <tr>
              <th class="px-4 py-2 border">No</th>
              <th class="px-4 py-2 border">Nama</th>
              <th class="px-4 py-2 border">Email</th>
              <th class="px-4 py-2 border">Kelas</th>
            </tr>
          </thead>
          <tbody>
            @forelse($students as $index => $student)
              <tr class="hover:bg-gray-50">
                <td class="px-4 py-2 border text-center">{{ $index + 1 }}</td>
                <td class="px-4 py-2 border">{{ $student->name }}</td>
                <td class="px-4 py-2 border">{{ $student->email }}</td>
                <td class="px-4 py-2 border text-center">{{ $student->class }}</td>
              </tr>
            @empty
              <tr>
                <td colspan="4" class="text-center p-4">Tidak ada data siswa.</td>
              </tr>
            @endforelse
          </tbody>
        </table>
      </div>
    </main>

  </section>

</body>
</html>
