@extends('frontend.layouts.master')

@section('title')
{{ __('levels.blogs') }} | {{ settings()->name }}
@endsection

@section('content')

<!-- Blogs Hero Header -->

<section class="container-fluid p-0">

    <div class="d-flex align-items-center justify-content-center text-center"
        style="
            background: url('{{ asset('images/blog-bg.jpg') }}') center center/cover no-repeat;
            min-height: 300px;
            position: relative;
        ">

        <div class="position-relative">
            <h1 class="display-4 fw-bold mb-2 text-dark">
                {{ __('levels.blogs') }}
            </h1>

            <p class="mb-0 text-dark fw-semibold">
                Home / {{ __('levels.blogs') }}
            </p>
        </div>

    </div>

</section>

<!-- Blogs Content -->

<section class="container-fluid pb-5">


<div class="container pt-5 pb-5">

    <div class="page-content blogs">

        <div class="row row-cols-1 row-cols-md-3 g-4 blogs">

            @foreach ($blogs as $blog)

                <div class="col-lg-4">

                    <div class="card h-100 shadow-sm border-0">

                        <a href="{{ route('blog.details',$blog->id) }}">
                            <img src="{{ $blog->image }}"
                                 class="card-img-top"
                                 alt="{{ $blog->title }}">
                        </a>

                        <div class="card-body">

                            <a href="{{ route('blog.details',$blog->id) }}"
                               class="text-decoration-none">

                                <h4 class="card-title text-dark">
                                    {{ $blog->title }}
                                </h4>

                            </a>

                        </div>

                        <div class="card-footer pb-3 bg-white border-0">

                            <div class="d-flex justify-content-between align-items-center">

                                <p class="card-text mb-0">
                                    <i class="fa fa-user me-2"></i>
                                    <small class="text-body-secondary">
                                        {{ $blog->user->name }}
                                    </small>
                                </p>

                                <p class="card-text mb-0">
                                    <i class="fa fa-eye me-2"></i>
                                    <small class="text-body-secondary me-2">
                                        {{ $blog->views }}
                                    </small>

                                    <i class="fa fa-calendar me-2"></i>
                                    <small class="text-body-secondary">
                                        {{ $blog->updated_at->format('d M Y h:i A') }}
                                    </small>
                                </p>

                            </div>

                        </div>

                    </div>

                </div>

            @endforeach

        </div>

        <div class="mt-4 text-center">
            {{ $blogs->links() }}
        </div>

    </div>

</div>


</section>

@endsection
