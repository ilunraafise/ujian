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

        <!-- Informasi User (Form-Style) -->
        <div class="space-y-4 text-left">
            <div>
                <label class="block text-sm font-medium text-gray-700 mb-1">Nama Lengkap</label>
                <input type="text" value="{{ $user->name }}"
                       class="w-full px-4 py-2 border border-gray-300 rounded-lg bg-gray-100"
                       readonly>
            </div>

            <div>
                <label class="block text-sm font-medium text-gray-700 mb-1">Email</label>
                <input type="email" value="{{ $user->email }}"
                       class="w-full px-4 py-2 border border-gray-300 rounded-lg bg-gray-100"
                       readonly>
            </div>
        </div>

        <!-- Tombol Aksi -->
        <div class="flex justify-center gap-4 mt-8">
            <a href="{{ route('profile.edit') }}"
               class="bg-blue-600 hover:bg-blue-700 text-white px-4 py-2 rounded-lg">
                Edit Profil
            </a>

            <form method="POST" action="{{ route('profile.destroy') }}"
                  onsubmit="return confirm('Yakin ingin menghapus akun?')">
                @csrf
                @method('DELETE')
                <button type="submit"
                        class="bg-red-600 hover:bg-red-700 text-white px-4 py-2 rounded-lg">
                    Hapus Akun
                </button>
            </form>
        </div>
    </div>
</div>
@endsection
