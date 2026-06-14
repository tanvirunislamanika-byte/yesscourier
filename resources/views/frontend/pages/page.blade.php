@extends('frontend.layouts.master')

@section('title')
    {{ @$page->title }} | {{ settings()->name }}
@endsection

@section('content')

@php
    // Description formatting:
    $description = $page->description;

    $formattedDescription = collect(explode('#', $description))
        ->filter()
        ->map(function ($text) {
            return '' . trim($text) . '</p>';
        })
        ->implode('');
@endphp

<!-- HERO HEADER -->
<section class="container-fluid p-0">

    <div class="text-center d-flex align-items-center justify-content-center"
        style="
            background: url('{{ asset('images/aboutus.jpg') }}') center center/cover no-repeat;
            min-height: 250px;
            position: relative;
        ">

        <!-- Title -->
        <div class="position-relative">
            <h1 class="fw-bold display-6 text-white">
                {{ @$page->title }}
            </h1>
        </div>

    </div>

</section>

<!-- CONTENT -->
@php
    $description = $formattedDescription;

    // "text" detect করে heading বানানো
    $description = preg_replace_callback('/"([^"]+)"/', function ($matches) {
        return '<h4 class="fw-bold text-primary text-decoration-underline mb-3">'
                . $matches[1] .
               '</h4>';
    }, $description);
@endphp

<section class="container py-5">

    <div class="row justify-content-center">
        <div class="col-lg-10">

            <div class="card border-0 shadow-sm rounded-4">
                <div class="card-body p-4 p-md-5">

                    <div class="page-content">
                        {!! $description !!}
                    </div>

                </div>
            </div>

        </div>
    </div>

</section>

@endsection