<section class="container-fluid py-5 pb-0">
    <div class="container mb-5">

        <div class="row mb-4">
            <div class="col-lg-8 m-auto text-center">
                <h3 class="display-6 fw-bold">
                    <span class="section-title">{{ __('levels.why') }} Choose US</span>
                </h3>
            </div>
        </div>

        <div class="row g-4">

            @foreach ($whycouriers as $whycourier)

                <div class="col-lg-4 col-sm-6">

                    <div class="card h-100 border-0 shadow-sm why-card">

                        <div class="card-body p-4 text-start">

                            <!-- IMAGE TOP -->
                            <div class="mb-3">
                                <img src="{{ $whycourier->image }}"
                                     style="width:70px; height:70px; object-fit:contain;">
                            </div>

                            <!-- TEXT BELOW -->
                            <h5 class="fw-bold mb-0 text-dark">
                                {{ $whycourier->title }}
                            </h5>

                        </div>

                    </div>

                </div>

            @endforeach

        </div>

    </div>
</section>

<style>
.why-card{
    background: linear-gradient(
        180deg,
        #e6f7ee 0%,
        #ffffff 40%,
        #ffe4cc 100%
    );

    border-radius: 16px;
    transition: all 0.3s ease;
}

.why-card:hover{
    transform: translateY(-8px);
    box-shadow: 0 15px 30px rgba(0,0,0,0.15);
}
</style>