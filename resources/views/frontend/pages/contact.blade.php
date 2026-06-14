@extends('frontend.layouts.master')

@section('title')
    {{ @$page->title }} | {{ settings()->name }}
@endsection

@section('content')

<!-- Hero Header -->
<section class="container-fluid p-0">

    <div class="d-flex align-items-center justify-content-center text-center"
        style="
            background: url('{{ asset('images/contact-banner.jpg') }}') center center/cover no-repeat;
            min-height: 300px;
            position: relative;
        ">

        <div class="position-relative">
            <h1 class="display-4 fw-bold mb-2 text-white">
                {{ @$page->title }}
            </h1>

            <p class="mb-0 text-white">
                Home / {{ @$page->title }}
            </p>
        </div>

    </div>

</section>

<!-- Contact Content -->
<section class="container-fluid py-5 bg-light">

    <div class="container">

        <!-- Description -->
        <div class="row mb-5">
    <div class="col-lg-8 mx-auto text-center">
        <div class="page-content">
            {!! str_replace(
                'Take a look at the most commonly asked questions.',
                '<h2 class="fw-bold display-6 mb-4 text-dark">Take a look at the most commonly asked questions.</h2>',
                $page->description
            ) !!}
        </div>
    </div>
</div>

        <div class="row g-4 align-items-stretch">

            <!-- Contact Form -->
            <div class="col-lg-8">

                <div class="card border-0 shadow-lg rounded-4 h-100">
                    <div class="card-body p-4 p-lg-5">

                        <div class="mb-4">
                            <h3 class="fw-bold mb-2">
                                Send Us a Message
                            </h3>
                            <p class="text-muted mb-0">
                                Fill out the form below and our team will contact you shortly.
                            </p>
                        </div>

                        <form action="{{ route('contact.message.send') }}"
                              method="post"
                              enctype="multipart/form-data">
                            @csrf

                            <div class="row">

                                <div class="col-md-6 mb-3">
                                    <label class="form-label fw-semibold">
                                        {{ __('levels.name') }}
                                    </label>

                                    <input type="text"
                                           class="form-control form-control-lg"
                                           name="name"
                                           placeholder="{{ __('levels.enter_name') }}"
                                           value="{{ old('name') }}">

                                    @error('name')
                                        <p class="text-danger mt-2">{{ $message }}</p>
                                    @enderror
                                </div>

                                <div class="col-md-6 mb-3">
                                    <label class="form-label fw-semibold">
                                        {{ __('levels.email') }}
                                    </label>

                                    <input type="email"
                                           class="form-control form-control-lg"
                                           name="email"
                                           placeholder="{{ __('levels.enter_email') }}"
                                           value="{{ old('email') }}">

                                    @error('email')
                                        <p class="text-danger mt-2">{{ $message }}</p>
                                    @enderror
                                </div>

                            </div>

                            <div class="mb-3">
                                <label class="form-label fw-semibold">
                                    {{ __('levels.subject') }}
                                </label>

                                <input type="text"
                                       class="form-control form-control-lg"
                                       name="subject"
                                       placeholder="{{ __('levels.enter_subject') }}"
                                       value="{{ old('subject') }}">

                                @error('subject')
                                    <p class="text-danger mt-2">{{ $message }}</p>
                                @enderror
                            </div>

                            <div class="mb-4">
                                <label class="form-label fw-semibold">
                                    {{ __('levels.message') }}
                                </label>

                                <textarea class="form-control"
                                          rows="6"
                                          name="message"
                                          placeholder="{{ __('levels.enter_your_message') }}">{{ old('message') }}</textarea>

                                @error('message')
                                    <p class="text-danger mt-2">{{ $message }}</p>
                                @enderror
                            </div>

                            <button type="submit"
                                    class="btn btn-primary btn-lg px-5 rounded-pill">
                                <i class="fa fa-paper-plane me-2"></i>
                                {{ __('levels.submit') }}
                            </button>

                        </form>

                    </div>
                </div>

            </div>

            <!-- Contact Info -->
            <div class="col-lg-4">

                <div class="card border-0 shadow-lg rounded-4 h-100 text-white"
                     style="background: linear-gradient(135deg,#ff8c00 0%,#ffb347 45%,#198754 100%);">

                    <div class="card-body p-4 p-lg-5">

                        <h3 class="fw-bold mb-4">
                            Contact Information
                        </h3>

                        <div class="d-flex mb-4">
                            <div class="me-3">
                                <i class="fa fa-envelope fa-lg"></i>
                            </div>
                            <div>
                                <h6 class="fw-bold mb-1">
                                    {{ __('levels.email') }}
                                </h6>
                                <span>{{ settings()->email }}</span>
                            </div>
                        </div>

                        <div class="d-flex mb-4">
                            <div class="me-3">
                                <i class="fa fa-phone fa-lg"></i>
                            </div>
                            <div>
                                <h6 class="fw-bold mb-1">
                                    {{ __('levels.phone') }}
                                </h6>
                                <span>{{ settings()->phone }}</span>
                            </div>
                        </div>

                        <div class="d-flex">
                            <div class="me-3">
                                <i class="fa fa-location-dot fa-lg"></i>
                            </div>
                            <div>
                                <h6 class="fw-bold mb-1">
                                    {{ __('levels.address') }}
                                </h6>
                                <span>{{ settings()->address }}</span>
                            </div>
                        </div>

                    </div>

                </div>

            </div>

        </div>

    </div>

</section>
```

<!-- Google Map -->
<section class="p-0">
    <iframe
        src="{{ section(\App\Enums\SectionType::MAP_LINK,'map_link') }}"
        width="100%"
        height="700"
        allowfullscreen
        loading="lazy">
    </iframe>
</section>

@endsection