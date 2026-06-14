@extends('frontend.layouts.master')
@section('title')
    {{ __('levels.parcel_tracking') }} | {{ @settings()->name }}
@endsection 

@section('content') 

<section class="container-fluid py-5 bg-light">
    <div class="container">

        <!-- Search Box -->
        <div class="row">
            <div class="col-lg-8 mx-auto">
                <form action="{{ route('tracking.index') }}" method="GET">
                    <div class="input-group shadow-sm">
                        <input type="text"
                            class="form-control form-control-lg"
                            placeholder="{{ __('levels.enter_tracking_id') }}"
                            name="tracking_id"
                            value="{{ $request->tracking_id }}">
                        <button class="btn btn-primary px-4">
                            {{ __('levels.track_now') }}
                        </button>
                    </div>
                </form>

                <h4 class="text-center mt-4 fw-bold">
                    {{ __('levels.parcel_tracking_no') }}:
                    <span class="text-primary">#{{ $request->tracking_id }}</span>
                </h4>
            </div>
        </div>

        <!-- Timeline -->
        <div class="row mt-5">
            <div class="col-lg-10 mx-auto">

                @if(!empty($request->tracking_id) && $parcel)

                    @foreach ($parcelevents as $log)

                        @php
                            $isCancel = !empty($log->cancel_parcel_id);
                        @endphp

                        <div class="card mb-3 shadow-sm border-0">
                            <div class="card-body">

                                <div class="d-flex justify-content-between align-items-start">

                                    <!-- Left Icon -->
                                    <div class="me-3">
                                        <span class="badge bg-{{ $isCancel ? 'danger' : 'success' }} p-3 rounded-circle">
                                            <i class="fas fa-truck"></i>
                                        </span>
                                    </div>

                                    <!-- Content -->
                                    <div class="flex-grow-1">

                                        <h6 class="fw-bold mb-1">
                                            {{ __('parcelLogs.'.$log->parcel_status) }}
                                            @if($isCancel)
                                                <span class="text-danger">(Cancelled)</span>
                                            @endif
                                        </h6>

                                        <p class="mb-1 small text-muted">
                                            {{ __('levels.note') }}: {{ $log->note }}
                                        </p>

                                        <div class="row small text-muted">

                                            <div class="col-md-6">
                                                <strong>{{ __('levels.created_by') }}</strong><br>
                                                {{ $log->user->name }} <br>
                                                {{ $log->user->mobile }}
                                            </div>

                                            <div class="col-md-6 text-md-end">
                                                <strong>Date</strong><br>
                                                {{ dateFormat($log->created_at) }} <br>
                                                {{ date('h:i a', strtotime($log->created_at)) }}
                                            </div>

                                        </div>

                                    </div>

                                </div>

                            </div>
                        </div>

                    @endforeach

                    <!-- Parcel Created -->
                    <div class="card border-success shadow-sm">
                        <div class="card-body">

                            <h6 class="fw-bold text-success">
                                {{ __('parcel.parcel_create') }}
                            </h6>

                            <p class="mb-1">
                                {{ $parcel->merchant->user->name }} <br>
                                {{ $parcel->merchant->user->mobile }} <br>
                                {{ $parcel->merchant->user->email }}
                            </p>

                            <small class="text-muted">
                                {{ dateFormat($parcel->created_at) }} |
                                {{ date('h:i a', strtotime($parcel->created_at)) }}
                            </small>

                        </div>
                    </div>

                @elseif(!empty($request->tracking_id) && !$parcel)

                    <div class="text-center py-5">
                        <img src="{{ static_asset('frontend/images/parcel-was-not-found.png') }}"
                            class="img-fluid" style="max-width: 350px;">
                        <h5 class="mt-3 text-danger">Parcel Not Found</h5>
                    </div>

                @endif

            </div>
        </div>

    </div>
</section>

@endsection