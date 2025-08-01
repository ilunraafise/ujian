@extends('layouts.blank')

@section('content')
<div class="min-h-screen flex items-center justify-center bg-gray-100">
    <div class="relative bg-white shadow-md rounded-lg p-8 max-w-md w-full">
        <!-- Tombol Back -->
        <a href="{{ Auth::user()->hasRole('teacher') ? route('dashboard.courses.index') : route('dashboard.learning.index') }}"
           class="absolute top-4 left-4 flex items-center text-sm text-gray-600 hover:text-blue-600">
            <svg xmlns="http://www.w3.org/2000/svg"
                 class="h-5 w-5 mr-1" fill="none" viewBox="0 0 24 24"
                 stroke="currentColor" stroke-width="2">
                <path stroke-linecap="round" stroke-linejoin="round"
                      d="M15 19l-7-7 7-7" />
            </svg>
            Kembali
        </a>

        <!-- Foto Profil -->
        <div class="flex justify-center mb-6">
            <img src="https://ui-avatars.com/api/?name={{ urlencode($user->name) }}&background=0D8ABC&color=fff&size=128"
                 alt="Foto Profil"
                 class="w-32 h-32 rounded-full object-cover border-4 border-blue-600">
        </div>

        <!-- Status -->
        @if (session('status') === 'profile-updated')
            <div class="mb-4 text-green-600 text-center font-semibold">
                Profil berhasil diperbarui.
            </div>
        @endif

        <!-- Form Edit Profil -->
        <form method="POST" action="{{ route('profile.update') }}" class="space-y-4 text-left">
            @csrf
            @method('PATCH')

            <div>
                <label for="name" class="block text-sm font-medium text-gray-700 mb-1">Nama Lengkap</label>
                <input type="text" name="name" id="name"
                       value="{{ old('name', $user->name) }}"
                       class="w-full px-4 py-2 border border-gray-300 rounded-lg"
                       required>
                @error('name')
                    <p class="text-red-600 text-sm">{{ $message }}</p>
                @enderror
            </div>

            <div>
                <label for="email" class="block text-sm font-medium text-gray-700 mb-1">Email</label>
                <input type="email" name="email" id="email"
                       value="{{ old('email', $user->email) }}"
                       class="w-full px-4 py-2 border border-gray-300 rounded-lg"
                       required>
                @error('email')
                    <p class="text-red-600 text-sm">{{ $message }}</p>
                @enderror
            </div>

            <button type="submit"
                    class="w-full bg-blue-600 hover:bg-blue-700 text-white px-4 py-2 rounded-lg">
                Simpan Perubahan
            </button>
        </form>

        <!-- Garis -->
        <div class="border-t border-gray-200 my-6"></div>

        <!-- Form Ubah Password -->
        <h3 class="text-lg font-bold mb-4 text-left">Ubah Password</h3>

        <form method="POST" action="{{ route('password.update') }}" class="space-y-4 text-left">
            @csrf
            @method('PUT')

            <div>
                <label class="block text-sm font-medium text-gray-700 mb-1">Password Saat Ini</label>
                <input type="password" name="current_password"
                       class="w-full px-4 py-2 border border-gray-300 rounded-lg" required>
                @error('current_password')
                    <p class="text-red-600 text-sm">{{ $message }}</p>
                @enderror
            </div>

            <div>
                <label class="block text-sm font-medium text-gray-700 mb-1">Password Baru</label>
                <input type="password" name="password"
                       class="w-full px-4 py-2 border border-gray-300 rounded-lg" required>
                @error('password')
                    <p class="text-red-600 text-sm">{{ $message }}</p>
                @enderror
            </div>

            <div>
                <label class="block text-sm font-medium text-gray-700 mb-1">Konfirmasi Password Baru</label>
                <input type="password" name="password_confirmation"
                       class="w-full px-4 py-2 border border-gray-300 rounded-lg" required>
            </div>

            <button type="submit"
                    class="w-full bg-blue-600 hover:bg-blue-700 text-white px-4 py-2 rounded-lg">
                Simpan Password Baru
            </button>
        </form>
    </div>
</div>
@endsection
