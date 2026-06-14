<section class="py-3 pb-2">
    <div class="mb-5">

        <div class="mb-3">
            <h3 class="display-6 title text-center mb-5">
                <span class="section-title">{{ __('levels.happy_achievement') }}</span>
            </h3>
        </div>

        <div class="rounded-4 overflow-hidden shadow-sm"
            style="
                background:
               
                url('{{ asset('images/achievement-bg.jpg') }}');
                background-size: cover;
                background-position: center;
                background-repeat: no-repeat;
            ">

            <div class="container-fluid">
                <div class="container">
                    <div class="row py-4 align-items-center">

                        <!-- Branch -->
                        <div class="col-lg-3 col-sm-6 text-center mb-4 mb-lg-0">
                            <div class="d-flex align-items-center justify-content-center achievement">
                                <div class="text-center mb-0 icon me-3">
                                    <i class="{{ section(\App\Enums\SectionType::ACHIEVEMENT,'branch_icon') }} text-white fs-1"></i>
                                </div>

                                <div class="icon-text text-start">
                                    <h2 class="mb-0 fw-bold text-white">
                                        <span class="odometer"
                                            data-count="{{ section(\App\Enums\SectionType::ACHIEVEMENT,'branch_count') }}">0</span>
                                        <span class="odometer-position"></span>
                                    </h2>

                                    <p class="mb-0 text-white">
                                        {{ section(\App\Enums\SectionType::ACHIEVEMENT,'branch_title') }}
                                    </p>
                                </div>
                            </div>
                        </div>

                        <!-- Parcel -->
                        <div class="col-lg-3 col-sm-6 text-center mb-4 mb-lg-0">
                            <div class="d-flex align-items-center justify-content-center achievement">
                                <div class="text-center mb-0 icon me-3">
                                    <i class="{{ section(\App\Enums\SectionType::ACHIEVEMENT,'parcel_icon') }} text-white fs-1"></i>
                                </div>

                                <div class="icon-text text-start">
                                    <h2 class="mb-0 fw-bold text-white">
                                        <span class="odometer"
                                            data-count="{{ section(\App\Enums\SectionType::ACHIEVEMENT,'parcel_count') }}">0</span>
                                        <span class="odometer-position"></span>
                                    </h2>

                                    <p class="mb-0 text-white">
                                        {{ section(\App\Enums\SectionType::ACHIEVEMENT,'parcel_title') }}
                                    </p>
                                </div>
                            </div>
                        </div>

                        <!-- Merchant -->
                        <div class="col-lg-3 col-sm-6 text-center mb-4 mb-sm-0">
                            <div class="d-flex align-items-center justify-content-center achievement">
                                <div class="text-center mb-0 icon me-3">
                                    <i class="{{ section(\App\Enums\SectionType::ACHIEVEMENT,'merchant_icon') }} text-white fs-1"></i>
                                </div>

                                <div class="icon-text text-start">
                                    <h2 class="mb-0 fw-bold text-white">
                                        <span class="odometer"
                                            data-count="{{ section(\App\Enums\SectionType::ACHIEVEMENT,'merchant_count') }}">0</span>
                                        <span class="odometer-position"></span>
                                    </h2>

                                    <p class="mb-0 text-white">
                                        {{ section(\App\Enums\SectionType::ACHIEVEMENT,'merchant_title') }}
                                    </p>
                                </div>
                            </div>
                        </div>

                        <!-- Reviews -->
                        <div class="col-lg-3 col-sm-6 text-center">
                            <div class="d-flex align-items-center justify-content-center achievement">
                                <div class="text-center mb-0 icon me-3">
                                    <i class="{{ section(\App\Enums\SectionType::ACHIEVEMENT,'reviews_icon') }} text-white fs-1"></i>
                                </div>

                                <div class="icon-text text-start">
                                    <h2 class="mb-0 fw-bold text-white">
                                        <span class="odometer"
                                            data-count="{{ section(\App\Enums\SectionType::ACHIEVEMENT,'reviews_count') }}">0</span>
                                        <span class="odometer-position"></span>
                                    </h2>

                                    <p class="mb-0 text-white">
                                        {{ section(\App\Enums\SectionType::ACHIEVEMENT,'reviews_title') }}
                                    </p>
                                </div>
                            </div>
                        </div>

                    </div>
                </div>
            </div>

        </div>

    </div>
</section>