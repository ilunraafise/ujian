<!DOCTYPE html>
<html lang="id">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Login Ujian CBT MI</title>
  <script src="https://cdn.tailwindcss.com"></script>
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet"/>
</head>

<body class="bg-gray-100 font-poppins">

  <section class="flex items-center justify-center min-h-screen px-4">
    <div class="bg-white shadow rounded-lg w-full max-w-md p-8">
      <div class="flex justify-center mb-6">
        <img src="{{ asset('/images/logo/logo_sekolah.png') }}" alt="logo" class="w-40">
      </div>
      <h2 class="text-2xl font-bold text-center mb-6 text-gray-800">Masuk Akun</h2>

      {{-- Notifikasi error global --}}
      @if ($errors->any())
        <div class="bg-red-100 border border-red-400 text-red-700 px-4 py-3 rounded mb-4">
          <span>Periksa kembali email & password. Semua wajib diisi.</span>
        </div>
      @endif

      <form method="POST" action="{{ route('login') }}" class="space-y-5">
        @csrf

        {{-- Email --}}
        <div>
          <label for="email" class="block mb-1 font-semibold text-gray-700">Email</label>
          <input type="email" name="email" id="email"
                 value="{{ old('email') }}"
                 class="w-full border-gray-300 rounded px-4 py-2 focus:outline-none focus:ring focus:border-blue-500 @error('email') border-red-500 @enderror">
          @error('email')
            <p class="text-red-500 text-sm mt-1">{{ $message }}</p>
          @enderror
        </div>

        {{-- Password --}}
        <div>
          <label for="password" class="block mb-1 font-semibold text-gray-700">Password</label>
          <input type="password" name="password" id="password"
                 class="w-full border-gray-300 rounded px-4 py-2 focus:outline-none focus:ring focus:border-blue-500 @error('password') border-red-500 @enderror">
          @error('password')
            <p class="text-red-500 text-sm mt-1">{{ $message }}</p>
          @enderror
        </div>

        {{-- Remember --}}
        <div class="flex items-center">
          <input type="checkbox" name="remember" id="remember" class="h-4 w-4 text-blue-600 border-gray-300 rounded"
                 {{ old('remember') ? 'checked' : '' }}>
          <label for="remember" class="ml-2 block text-sm text-gray-700">
            Tetap masuk
          </label>
        </div>

        {{-- Submit --}}
        <button type="submit"
                class="w-full bg-green-600 text-white font-semibold py-3 hover:bg-green-700 transition">
          Masuk
        </button>

        {{-- Link Register --}}
        <p class="text-center text-sm text-gray-600">
          Belum punya akun?
          <a href="{{ route('register') }}" class="text-green-600 hover:underline">Daftar</a>
        </p>
      </form>

    </div>
  </section>

</body>
</html>
