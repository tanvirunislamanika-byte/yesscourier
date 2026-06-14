<footer class="container-fluid text-white"
    style="
        background: linear-gradient(135deg, #1a120b 0%, #7a3e00 35%, #0b3d2e 100%);
    ">

    <div class="container text-center">
        <div class="py-5">
            <div class="row my-5">

                <!-- Logo Section -->
                <div class="col-lg-3 col-sm-6 mb-4">
                    <div class="footer-logo text-start">
                        <a href="{{ route('home') }}" class="d-inline-block p-2 bg-white rounded">
                            <img class="logo" src="{{ settings()->light_logo_image }}" width="200" alt="Logo">
                        </a>

                        <p class="text-white mt-3">
                            {!! section(\App\Enums\SectionType::ABOUT,'about_us') !!}
                        </p>
                    </div>

                    <div>
                        <h4 class="text-white text-start">
                            {{ __('levels.download_app') }}
                        </h4>

                        <div class="d-flex justify-content-start align-items-center mt-4">
                            <div class="me-4">
                                <a href="{{ section(\App\Enums\SectionType::APP_LINK,'playstore_link') }}"
                                    class="text-white fs-2">
                                    <i class="{{ section(\App\Enums\SectionType::APP_LINK,'playstore_icon') }}"></i>
                                </a>
                            </div>

                            <div>
                                <a href="{{ section(\App\Enums\SectionType::APP_LINK,'ios_link') }}"
                                    class="text-white fs-2">
                                    <i class="{{ section(\App\Enums\SectionType::APP_LINK,'ios_icon') }}"></i>
                                </a>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Services / Pricing -->
                @if (tenant())
                    <div class="col-lg-3 col-sm-6 mb-4">
                        <h4 class="text-white text-start">
                            {{ __('levels.available_services') }}
                        </h4>

                        <ul class="list-unstyled mt-3 text-start">
                            @foreach ($take_services as $footer_service)
                                <li class="mb-2">
                                    <a href="#" class="text-white text-decoration-none">
                                        {{ $footer_service->title }}
                                    </a>
                                </li>
                            @endforeach
                        </ul>
                    </div>
                @else
                    <div class="col-lg-3 col-sm-6 mb-4">
                        <h4 class="text-white text-start">
                            {{ __('levels.pricing') }}
                        </h4>

                        <ul class="list-unstyled mt-3 text-start">
                            @foreach ($plans as $plan)
                                <li class="mb-2">
                                    <a href="#" class="text-white text-decoration-none">
                                        {{ $plan->name }}
                                    </a>
                                </li>
                            @endforeach
                        </ul>
                    </div>
                @endif

                <!-- About -->
                <div class="col-lg-3 col-sm-6 mb-4">
                    <h4 class="text-white text-start">
                        {{ __('levels.about') }}
                    </h4>

                    <ul class="list-unstyled mt-3 text-start">
                        <li class="mb-2"><a href="{{ route('get.faq.index') }}" class="text-white text-decoration-none">{{ __('levels.faq') }}</a></li>
                        <li class="mb-2"><a href="{{ route('aboutus.index')}}" class="text-white text-decoration-none">{{ __('levels.about_us') }}</a></li>
                        <li class="mb-2"><a href="{{ route('contact.send.page')}}" class="text-white text-decoration-none">{{ __('levels.contact_us') }}</a></li>
                        <li class="mb-2"><a href="{{ route('privacy.policy.index') }}" class="text-white text-decoration-none">{{ __('levels.privacy_policy') }}</a></li>
                        <li class="mb-2"><a href="{{ route('termsof.condition.index') }}" class="text-white text-decoration-none">{{ __('levels.terms_of_use') }}</a></li>
                    </ul>
                </div>

                <!-- Subscribe -->
                <div class="col-lg-3 col-sm-6">
                    <h4 class="text-white text-start">
                        {{ section(\App\Enums\SectionType::SUBSCRIBE,'subscribe_title') }}
                    </h4>

                    <p class="text-white mt-3 text-start">
                        {{ section(\App\Enums\SectionType::SUBSCRIBE,'subscribe_description') }}
                    </p>

                    <form action="{{ route('subscribe.store') }}" method="post">
                        @csrf
                        <div class="input-group mb-3">
                            <input type="email"
                                class="form-control"
                                placeholder="{{ __('placeholder.enter_email') }}"
                                name="email"
                                required>

                            <button type="submit" class="btn btn-warning text-dark">
                                <i class="fa fa-paper-plane"></i>
                            </button>
                        </div>
                    </form>

                    <h4 class="text-white text-start mt-3">
                        {{ __('levels.social') }}
                    </h4>

                    <div class="row">
                        @foreach ($social_links as $social)
                            <div class="col-2 mt-3 text-start">
                                <a href="{{ $social->link }}" class="text-white fs-4">
                                    <i class="{{ $social->icon }}"></i>
                                </a>
                            </div>
                        @endforeach
                    </div>
                </div>

            </div>
        </div>

        <!-- Language -->
        <ul class="d-flex flex-wrap justify-content-center list-unstyled pb-3 mb-0 gap-3">
            <li><a class="text-white text-decoration-none" href="{{ route('setlocalization','en') }}">🇺🇸 English</a></li>
            <li><a class="text-white text-decoration-none" href="{{ route('setlocalization','bn') }}">🇧🇩 Bangla</a></li>
            <li><a class="text-white text-decoration-none" href="{{ route('setlocalization','in') }}">🇮🇳 Hindi</a></li>
            <li><a class="text-white text-decoration-none" href="{{ route('setlocalization','ar') }}">🇸🇦 Arabic</a></li>
            <li><a class="text-white text-decoration-none" href="{{ route('setlocalization','fr') }}">🇫🇷 French</a></li>
            <li><a class="text-white text-decoration-none" href="{{ route('setlocalization','es') }}">🇪🇸 Spanish</a></li>
            <li><a class="text-white text-decoration-none" href="{{ route('setlocalization','zh') }}">🇨🇳 Chinese</a></li>
        </ul>
    </div>
</footer>

<!-- Bottom Footer -->
<footer class="container-fluid border-top border-dark"
    style="background: #0b0b0b;">
    <div class="container text-center">
        <p class="text-white py-3 mb-0">
            {{ settings()->copyright }}
        </p>
    </div>
</footer>