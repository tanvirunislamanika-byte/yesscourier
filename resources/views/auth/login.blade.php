@extends('auth.Layouts')
@section('title','Login')
@section('content')
<style>
    .floating-image {
        animation: float 3s ease-in-out infinite;
        display: block;
    }

    @keyframes float {
        0% {
            transform: translateY(0);
        }
        50% {
            transform: translateY(-15px);
        }
        100% {
            transform: translateY(0);
        }
    }
    
.splash-container {
    display: flex;
    justify-content: center;
    align-items: center;
    min-height: 100vh;
}

/* ✅ MAIN SECTION WIDTH CONTROL */
.splash-container .card {
    width: 80%;
    max-width: 750px;
    border-radius: 12px;
}

/* overall card width */
.splash-container .card {
    width: 85%;
    max-width: 1100px;
}
/* Desktop only */
@media (min-width: 992px) {

    .splash-container .col-lg-5 {
        flex: 0 0 45%;
        max-width: 45%;
    }

    .splash-container .col-lg-7 {
        flex: 0 0 55%;
        max-width: 55%;
    }

}

@media (max-width: 768px) {

    .splash-container .card {
        width: 95% !important;
        max-width: 100% !important;
    }

    .splash-container .col-lg-5,
    .splash-container .col-lg-7 {
        flex: 0 0 100% !important;
        max-width: 100% !important;
    }

    .footer-img {
        display: none !important;
    }

    #loginForm .form-control {
        width: 100% !important;
        font-size: 16px;
    }

    #loginForm .btn {
        width: 100% !important;
    }

    .card-footer {
        display: flex;
        flex-direction: column;
    }

    .card-footer-item {
        width: 100% !important;
        text-align: center;
        padding: 10px;
    }

    .form-check-label {
        display: inline !important;
        margin-left: 8px;
    }
}
/* form inside full use */
#loginForm {
    width: 100%;
    max-width: 100%;
}

/* Input focus state */
.form-control:focus {
    border-color: #f37208 !important;
    color: #f37208 !important;
    
}
#loginForm .form-control {
    border-radius: 8px !important;
    border: 1px solid #ced4da;
    
}

#loginForm .btn {
    border-radius: 8px !important;
}
#loginForm .form-control:focus {
    border-color: #f37208 !important;
    box-shadow: none !important;
}
/* Optional: placeholder color change on focus */
.form-control:focus::placeholder {
    color: #f37208 !important;
    opacity: 0.7;
}
/* optional: even better spacing */
.splash-container .row {
    align-items: center;
}
.form-check-input {
    appearance: none;
    -webkit-appearance: none;
    width: 18px;
    height: 18px;
    border: 1px solid #000;
    border-radius: 3px;
    display: inline-block;
    position: relative;
    cursor: pointer;
}

/* Checked state */
.form-check-input:checked {
    background-color: #f37208;
    border-color: #000;
}

/* Tick mark */
.form-check-input:checked::after {
    content: "";
    position: absolute;
    left: 5px;
    top: 1px;
    width: 5px;
    height: 10px;
    border: solid #fff;
    border-width: 0 2px 2px 0;
    transform: rotate(45deg);

    
}
</style>
<div class="splash-container">
    <div class="card">
        <div class="row">
            <div class="col-lg-5">
                <div class="card auth-boxs">
                    <div class="card-header text-center">
                       
                       <span class="splash-description" style="font-size:28px; font-weight:700;">
    Login
</span>
                    </div>
                    <div class="card-body">
                        <form method="POST" action="{{ route('login') }}" id="loginForm">
                            @csrf
                            <div class="form-group">
                                <input id="email" type="text"
                                    class="form-control form-control-lg @error('email') is-invalid @enderror"
                                    name="email" required autocomplete="email" autofocus
                                    placeholder="Enter Email or Mobile"
                                    value="{{ Cookie::get('useremail') ?? old('email') }}">
                                @error('email')
                                    <span class="invalid-feedback" role="alert"><strong>{{ $message }}</strong></span>
                                @enderror
                            </div>
                            <div class="form-group">
                                <input id="password" type="password"
                                    class="form-control form-control-lg @error('password') is-invalid @enderror"
                                    name="password" required autocomplete="current-password" placeholder="Password"
                                    value="{{ Cookie::get('userpassword') }}">
                                @error('password')
                                    <span class="invalid-feedback" role="alert"><strong>{{ $message }}</strong></span>
                                @enderror
                            </div>

                            <div class="form-group">
                                <label class="custom-control custom-checkbox">
                                    <input class="form-check-input" type="checkbox" name="remember" id="remember"
                                        {{ old('remember') || Cookie::has('useremail') ? 'checked' : '' }}>
                                    <label class="form-check-label" for="remember">{{ __('Remember Me') }}</label>
                                </label>
                            </div>

                            <button type="submit"
    class="btn btn-lg btn-block"
    style="background-color:#f37208; border-color:#f37208; color:#fff;">
    Sign in
</button>

                            {{-- Demo Section --}}
                            @if (env('DEMO') == true)
                                <div class="text-center p-2"><span><b>Demo Login</b></span></div>
                                <div class="row">
                                    @if (tenant())
                                        {{-- Buttons for Subdomains --}}
                                        <div class="col-sm-6">
                                            <button type="button" class="btn btn-primary btn-lg btn-block mt-2 demo-login-btn"
                                                data-email="company@wemaxdevs.com" data-password="12345678">Admin</button>
                                        </div>
                                        <div class="col-sm-6">
                                            <button type="button" class="btn btn-primary btn-lg btn-block mt-2 demo-login-btn"
                                                data-email="branch@wemaxdevs.com" data-password="12345678">Branch</button>
                                        </div>
                                    @else
                                        {{-- Buttons for Main Domain --}}
                                        <div class="col-sm-12">
                                            <button type="button" class="btn btn-primary btn-lg btn-block mt-2 demo-login-btn"
                                                data-email="superadmin@admin.com" data-password="admin123">Demo Admin Login</button>
                                        </div>

                                         <!-- <div class="col-sm-6">
                                            @php 
                                                $domainRecord = \Stancl\Tenancy\Database\Models\Domain::first(); 
                                            @endphp
                                            @if($domainRecord)
                                                <a class="btn btn-primary btn-lg btn-block mt-2" 
                                                   href="{{ scheme_name() . $domainRecord->domain . '/login' }}" 
                                                   target="_blank">Company Panel</a>
                                            @else
                                                <button class="btn btn-secondary btn-lg btn-block mt-2" disabled title="No domains found in database">Company Panel</button>
                                            @endif
                                        </div> -->
                                    @endif
                                </div>
                            @endif
                        </form>
                    </div>
                    <div class="card-footer bg-white p-0">
                        <div class="card-footer-item card-footer-item-bordered">
                            <a href="{{ tenant() ? route('merchant.sign-up') : route('company.sign-up') }}" class="footer-link">Sign up here</a>
                        </div>
                        <div class="card-footer-item card-footer-item-bordered">
                            <a href="{{ route('password.request') }}" class="footer-link">Forgot Password</a>
                        </div>
                    </div>
                </div>
            </div>

            
          <div class="col-lg-7 footer-img text-center">

    <a href="{{ url('/') }}" class="navbar-brand d-block mb-4">
        <img class="logo-img" src="{{ settings()->logo_image }}" alt="logo">
    </a>

   <div class="mb-4">
    <h2 class="fw-bold mb-2">YCourier System</h2>
    <p class="text-muted fs-5">
        Manage your courier delivery system efficiently.
    </p>
</div>

<div class="d-flex justify-content-center">
    <img class="img-responsive floating-image w-50 mt-1"
         src="{{ static_asset('images/default/we-courier-process.png') }}"
         alt="Image">
</div>
    
</div>
        </div>
    </div>
</div>
@endsection

@push('scripts')
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script>
    $(document).ready(function() {
        // This script makes the Admin/Branch buttons work
        $('.demo-login-btn').on('click', function() {
            var email = $(this).data('email');
            var password = $(this).data('password');
            
            $('#email').val(email);
            $('#password').val(password);
            
            // Auto-submit after filling (optional, remove if you want to click Sign In manually)
            $('#loginForm').submit();
        });
    });
</script>
@endpush