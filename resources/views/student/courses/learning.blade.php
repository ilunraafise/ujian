<!doctype html>
<html>
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <script src="https://cdn.tailwindcss.com"></script>
  <link href="{{ asset('css/output.css') }}" rel="stylesheet" />
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700;800&display=swap" rel="stylesheet" />
</head>
<body class="font-poppins text-[#0A090B]">

  <!-- SECTION: Soal -->
  <section id="content">

    <!-- HEADER -->
    <div class="border-b border-[#EEEEEE]">
    <div class="nav relative flex items-center w-full h-[92px] max-w-[1280px] mx-auto justify-between p-5">
        <!-- Kiri: Info Course -->
        <div class="flex flex-col gap-[2px]">
        <p class="font-bold text-lg">{{ $course->name }}</p>
        <p class="font-semibold">Kelas {{ $course->category->name }}</p>
        </div>

        <!-- Tengah: Nomor Soal -->
        <div class="absolute left-1/2 transform -translate-x-1/2 bg-[#F3F4F6] rounded-full px-4 py-1 text-sm font-semibold text-[#333]">
        Soal ke-{{ $questionNumber }} dari {{ $totalQuestions }}
        </div>

        <!-- Kanan: User -->
        <div class="flex gap-3 items-center">
        <div class="flex flex-col text-right">
            <h1 class="font-semibold">{{ Auth::user()->name }}</h1>
            <p class="text-gray-600 font-reguler">Kelas {{ Auth::user()->class }}</p>
        </div>
        <div class="w-[46px] h-[46px]">
            <img src="{{ asset('images/icons/icon-profile.svg') }}" alt="photo">
        </div>
        </div>
    </div>
    </div>



    <!-- TIMER -->
    <div class="flex justify-center mt-6">
      <div id="timer" class="text-red-600 text-2xl font-extrabold"></div>
    </div>

    <!-- FORM -->
    <form 
      id="quiz-form"
      action="{{ route('dashboard.learning.course.answer.store', [
        'course' => $course->id, 
        'question' => $question->id
      ]) }}" 
      method="POST" 
      class="learning flex flex-col gap-[50px] items-center mt-[30px] w-full pb-[30px]"
    >
      @csrf

      <!-- PERTANYAAN -->
      <h2 class="w-[821px] font-extrabold text-2xl sm:text-3xl md:text-4xl lg:text-5xl leading-snug text-center">
        {{ $question->question }}
      </h2>

      <!-- GAMBAR (Opsional) -->
      @if($question->image)
        <div class="w-full flex justify-center mb-[30px]">
          <img src="{{ asset('storage/' . $question->image) }}" alt="Image for question" class="max-w-[600px] h-auto" />
        </div>
      @endif

      <!-- PILIHAN JAWABAN -->
      <div class="flex flex-col gap-[30px] max-w-[750px] w-full">
        @foreach($question->answers as $answer)
          <label 
            for="{{ $answer->id }}" 
            class="group flex items-center justify-between rounded-full w-full border border-[#EEEEEE] p-[18px_20px] gap-[14px] transition-all duration-300 has-[:checked]:border-2 has-[:checked]:border-[#0A090B]"
          >
            <div class="flex items-center gap-[14px]">
              <img src="{{ asset('images/icons/arrow-circle-right.svg') }}" alt="icon">
              <span class="font-semibold text-xl leading-[30px]">{{ $answer->answer }}</span>
            </div>
            <div class="hidden group-has-[:checked]:block">
              <img src="{{ asset('images/icons/tick-circle.svg') }}" alt="icon">
            </div>
            <input 
              type="radio" 
              name="answer_id" 
              id="{{ $answer->id }}" 
              value="{{ $answer->id }}" 
              class="hidden"
              {{ isset($studentAnswer) && $studentAnswer->answer_id == $answer->id ? 'checked' : '' }}
            >
          </label>
        @endforeach
      </div>

      <!-- TOMBOL KEMBALI & LANJUT -->
      <div class="flex gap-4">
        @php
          $prevQuestion = \App\Models\CourseQuestion::where('course_id', $course->id)
            ->where('id', '<', $question->id)
            ->orderBy('id', 'desc')
            ->first();
        @endphp

        @if($prevQuestion)
          <a 
            href="{{ route('dashboard.learning.course', [
              'course' => $course->id, 
              'question' => $prevQuestion->id
            ]) }}"
            class="w-fit p-[14px_40px] bg-gray-400 rounded-full font-bold text-sm text-white transition-all duration-300 hover:shadow-[0_4px_15px_0_#6436F14D] text-center align-middle"
          >
            ⬅ Kembali
          </a>
        @endif

        <button 
          type="submit" 
          class="w-fit p-[14px_40px] bg-[#01923F] rounded-full font-bold text-sm text-white transition-all duration-300 hover:shadow-[0_4px_15px_0_#6436F14D] text-center align-middle"
        >
          Simpan & Lanjut ➡
        </button>
      </div>

    </form>
  </section>

  <!-- TIMER SCRIPT -->
  <script>
    let duration = 60; // 90 menit contoh
    let courseId = "{{ $course->id }}";
    let key = 'ujianTimeLeft_' + courseId;

    @if (request()->has('start'))
        sessionStorage.removeItem(key);
    @endif

    let timeLeft = sessionStorage.getItem(key);
    if (!timeLeft) {
        timeLeft = duration;
    } else {
        timeLeft = parseInt(timeLeft);
    }

    const timer = setInterval(function() {
        if (timeLeft <= 0) {
        clearInterval(timer);
        sessionStorage.removeItem(key);
        document.getElementById('quiz-form').submit();
        } else {
        timeLeft--;
        sessionStorage.setItem(key, timeLeft);

        const minutes = Math.floor(timeLeft / 60);
        const seconds = timeLeft % 60;
        document.getElementById('timer').innerText =
            `${minutes.toString().padStart(2, '0')}:${seconds.toString().padStart(2, '0')}`;
        }
    }, 1000);
    </script>


</body>
</html>
