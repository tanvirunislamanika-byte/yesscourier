<section id="pricing" class="container-fluid py-5 pb-0">
    <div class="container pb-5">

        <div class="row mb-3">
            <div class="col-lg-8 m-auto">
                <h3 class="display-6 text-center mb-5">
                    <span class="section-title">
                        {{ settings()->name }} {{ __('levels.pricing') }}
                    </span>
                </h3>
            </div>
        </div>

        <div class="row g-4">

            @foreach ($plans as $plan)

                <div class="col-xl-4 col-lg-6">

                    <!-- CARD -->
                    <div class="card border-0 shadow-lg h-100">

                        <!-- HEADER -->
                        <div class="card-header text-center text-white fw-bold fs-3"
                             style="background:#f37208; border-radius: 12px 12px 0 0;">

                            {{ @$plan->name }}

                        </div>

                        <!-- BODY -->
                        <div class="card-body p-4 d-flex flex-column">

                            @php
                                $settings = App\Models\Backend\GeneralSettings::find(1);
                            @endphp

                            <!-- PRICE -->
                            <div class="text-center my-3">
                                <span class="fs-5 fw-semibold">
                                    {{ @$settings->currency }}
                                </span>

                                <span class="display-5 fw-bold text-dark">
                                    {{ @$plan->price }}
                                </span>

                                <div class="text-muted small">
                                    / {{ @$plan->intval_name }}
                                </div>

                                <div class="text-muted small">
                                    when billed annually
                                </div>
                            </div>

                            <hr>

                            <!-- FEATURES -->
                            <ul class="list-group list-group-flush mb-4">

                                <li class="list-group-item border-0 px-0">
                                    <i class="fa fa-box text-primary me-2"></i>
                                    Total parcel count <b>{{ @$plan->parcel_count }}</b>
                                </li>

                                @foreach ($allmodules as $module)

                                    @if (in_array($module, $plan->modules))
                                        <li class="list-group-item border-0 px-0">
                                            <i class="fa fa-check text-success me-2"></i>
                                            {{ __('permissions.' . @$module) }}
                                        </li>
                                    @else
                                        <li class="list-group-item border-0 px-0 text-muted">
                                            <i class="fa fa-times text-danger me-2"></i>
                                            {{ __('permissions.' . @$module) }}
                                        </li>
                                    @endif

                                @endforeach

                                <li class="list-group-item border-0 px-0">
                                    <i class="fa fa-plus text-success me-2"></i>
                                    {{ __('levels.more_modules') }}
                                </li>

                            </ul>

                            <!-- BUTTON -->
                            <div class="mt-auto text-center">
                                <a href="{{ route('register') }}"
                                   class="btn btn-primary w-100 fw-semibold py-2">
                                    Subscribe
                                </a>
                            </div>

                        </div>

                    </div>

                </div>

            @endforeach

        </div>

    </div>
</section>