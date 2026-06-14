<section class="container-fluid pb-3 banner-section">
    <div class="container" style="padding-top:120px; padding-bottom:120px;">
        <div class="row align-items-center mt-3">

            <!-- LEFT SIDE -->
            <div class="col-lg-6 hero-text">
                <h1 class="banner-hilight display-1 text-uppercase">
                    <span>{{ section(\App\Enums\SectionType::BANNER,'title_1') }}</span><br/>

                    <span class="text-primary " style="color: #f37208 !important;">
                        {{ section(\App\Enums\SectionType::BANNER,'title_2') }}
                    </span><br/>

                    <span>{{ section(\App\Enums\SectionType::BANNER,'title_3') }}</span>
                </h1>

                <p class="fs-1 banner-subtitle">
                    {{ section(\App\Enums\SectionType::BANNER,'sub_title') }}
                </p>

                <form action="{{ route('tracking.index') }}" method="get">
                    <div class="input-group mb-3 tracking-form">
                        <input type="text"
                               class="form-control"
                               placeholder="{{ __('levels.enter_tracking_id') }}"
                               name="tracking_id">

                        <div class="input-group-append">
                            <button type="submit" class="input-group-text bg-primary text-white">
                                {{ __('levels.track_now') }}
                            </button>
                        </div>
                    </div>
                </form>
            </div>

            <!-- RIGHT SIDE -->
            <div class="col-lg-6">
                <div class="position-relative offset-lg-1 text-center"
                     data-cue="slideInDown"
                     data-show="true">

                    @if(section(\App\Enums\SectionType::BANNER,'banner'))
                        <img src="{{ section(\App\Enums\SectionType::BANNER,'banner') }}"
                             class="banner-image" />
                    @endif

                </div>
            </div>

        </div>
    </div>
</section>

<style>
.banner-section{
    position: relative;
    background:
        linear-gradient(rgba(0, 0, 0, 0.69), rgba(14, 13, 13, 0.62)),
        url('{{ asset("images/banner-bg.png") }}');

    background-size: cover;
    background-position: center;
    background-repeat: no-repeat;

    min-height: 350px;
    display: flex;
    align-items: center;
}

/* LEFT TEXT FIX */
.hero-text h1,
.hero-text p,
.hero-text span{
    color: #fff !important;
}

.hero-text h1{
    text-shadow: 0 2px 12px rgba(0,0,0,0.6);
}

/* RIGHT IMAGE */
.banner-image{
    width: 95%;
    max-width: 550px;
    height: auto;
    display: block;
    margin: auto;

    animation: floatImg 3s ease-in-out infinite;
}

@keyframes floatImg{
    0%{
        transform: translateY(0);
    }
    50%{
        transform: translateY(-15px);
    }
    100%{
        transform: translateY(0);
    }
}

/* Mobile */
@media (max-width: 991px){
    .banner-section{
        min-height: auto;
        background-position: right center;
    }

    .banner-image{
        width: 85%;
        max-width: 400px;
        margin-top: 40px;
    }
}
    
</style>