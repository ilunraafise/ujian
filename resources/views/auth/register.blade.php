<!DOCTYPE html>
<html lang="id">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Register Ujian CBT MI</title>
  <script src="https://cdn.tailwindcss.com"></script>
  <link href="{{ asset('css/output.css') }}" rel="stylesheet">
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700;800&display=swap" rel="stylesheet"/>
</head>

<body class="bg-gray-100 font-poppins flex items-center justify-center min-h-screen">

  <div class="bg-white p-8 rounded-lg shadow-md w-full max-w-md">
    <div class="mb-6 text-center">
      <img src="{{ asset('/images/logo/logo_sekolah.png') }}" alt="logo" class="mx-auto w-40">
      <h2 class="text-2xl font-bold mt-4">Daftar Akun</h2>
    </div>

    <!-- Form -->
    <form method="POST" action="{{ route('register') }}">
      @csrf

      <!-- Error alert general -->
      @if ($errors->any())
        <div class="bg-red-100 border border-red-400 text-red-700 px-4 py-3 rounded mb-4">
          <strong>Terjadi kesalahan!</strong> Mohon periksa & isi lengkap form di bawah.
        </div>
      @endif

      <!-- Nama -->
      <div class="mb-4">
        <label for="name" class="block font-medium mb-1">Nama</label>
        <input type="text" name="name" id="name"
               value="{{ old('name') }}"
               class="w-full border border-gray-300 px-4 py-2 rounded focus:outline-none focus:ring focus:border-blue-500">
        @error('name')
          <p class="text-red-600 text-sm mt-1">{{ $message }}</p>
        @enderror
      </div>

      <!-- Email -->
      <div class="mb-4">
        <label for="email" class="block font-medium mb-1">Email</label>
        <input type="email" name="email" id="email"
               value="{{ old('email') }}"
               class="w-full border border-gray-300 px-4 py-2 rounded focus:outline-none focus:ring focus:border-blue-500">
        @error('email')
          <p class="text-red-600 text-sm mt-1">{{ $message }}</p>
        @enderror
      </div>

      <!-- Password -->
      <div class="mb-4">
        <label for="password" class="block font-medium mb-1">Password</label>
        <input type="password" name="password" id="password"
               class="w-full border border-gray-300 px-4 py-2 rounded focus:outline-none focus:ring focus:border-blue-500">
        @error('password')
          <p class="text-red-600 text-sm mt-1">{{ $message }}</p>
        @enderror
      </div>

      <!-- Konfirmasi Password -->
      <div class="mb-4">
        <label for="password_confirmation" class="block font-medium mb-1">Konfirmasi Password</label>
        <input type="password" name="password_confirmation" id="password_confirmation"
               class="w-full border border-gray-300 px-4 py-2 rounded focus:outline-none focus:ring focus:border-blue-500">
        @error('password_confirmation')
          <p class="text-red-600 text-sm mt-1">{{ $message }}</p>
        @enderror
      </div>

      <!-- Pilih Kelas -->
      <div class="mb-6">
        <label for="class" class="block font-medium mb-1">Pilih Kelas</label>
        <select name="class" id="class"
                class="w-full border border-gray-300 px-4 py-2 rounded focus:outline-none focus:ring focus:border-blue-500">
          <option value="">-- Pilih Kelas --</option>
          @for($i = 1; $i <= 6; $i++)
            <option value="{{ $i }}" {{ old('class') == $i ? 'selected' : '' }}>Kelas {{ $i }}</option>
          @endfor
        </select>
        @error('class')
          <p class="text-red-600 text-sm mt-1">{{ $message }}</p>
        @enderror
      </div>

      <!-- Tombol Daftar -->
      <div class="mb-4">
        <button type="submit"
                class="w-full bg-green-600 hover:bg-green-700 text-white font-semibold px-4 py-2 rounded">
          Daftar
        </button>
      </div>

      <!-- Link Login -->
      <p class="text-center text-sm text-gray-600">
        Sudah punya akun?
        <a href="{{ route('login') }}" class="text-green-600 hover:underline">Masuk</a>
      </p>

    </form>
  </div>

</body>
</html>
