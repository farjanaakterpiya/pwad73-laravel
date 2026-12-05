@extends('backend.layouts.app')

@section('main')

<main class="app-main">
        <!--begin::App Content Header-->
        <div class="app-content-header">
          <!--begin::Container-->
          <div class="container-fluid">
            <!--begin::Row-->
            <div class="row">
              <div class="col-sm-6">
                <h1 class="mb-0 fs-3">Product Entry</h1>
              </div>
              <div class="col-sm-6">
                <nav aria-label="breadcrumb">
                  <ol class="breadcrumb float-sm-end">
                    <li class="breadcrumb-item"><a href="#">Home</a></li>
                    <li class="breadcrumb-item active" aria-current="page">Dashboard</li>
                  </ol>
                </nav>
              </div>
            </div>
            <!--end::Row-->
          </div>
          <!--end::Container-->
        </div>
        <!--end::App Content Header-->
        <!--begin::App Content-->
        <div class="app-content">
          <!--begin::Container-->
          <div class="container-fluid">
            <div class="col-lg-12">
                <div class="card card-success card-outline mb-4">
                  <div class="card-header">
                    <div class="card-title">Browser Defaults &amp; Tooltips</div>
                  </div>
                  <div class="card-body">
                    

                    <p class="text-secondary small">
                      For browser-native validation feedback, omit
                      <code>novalidate</code> and the <code>.needs-validation</code> class.
                    </p>
                    <form method="post" action="{{route('products.store')}}" enctype="multipart/form-data">
                      @csrf
                      <div class="mb-3">
                        <label class="form-label" for="defaultEmail">Product Name</label>
                        <input type="text" name="name" class="form-control" id="defaultEmail" required value="{{old('name')}}" />

                      @error('name')
                      <div class="alert alert-danger">{{ $message }}
                      </div>
                      @enderror

                      <div class="mb-3">
                        <label class="form-label" for="defaultEmail">Category Name</label>
                        <select name="category" id="" class="form-control">
                          <option value="" selected disabled>Select one</option>
                          @foreach($cats as $cat)
                          <option value="{{$cat['id']}}">{{$cat['cat_name']}}</option>
                          @endforeach
                        </select>

                      @error('category')
                      <div class="alert alert-danger">{{ $message }}
                      </div>
                      @enderror

                      <div class="mb-3">
                        <label class="form-label" for="defaultUrl">Product Details</label>
                        <textarea name="description" rows="6" class="form-control" id="defaultUrl" required>{{old('description')}}</textarea>

                        @error('description')
                      <div class="alert alert-danger">{{ $message }}
                      </div>
                      @enderror
                      
                      <div class="mb-3">
                        <label class="form-label" for="defaultEmail">Price</label>
                        <input type="number" name="price" class="form-control" id="defaultEmail" required value="{{old('price')}}"/>

                        @error('price')
                      <div class="alert alert-danger">{{ $message }}
                      </div>
                      @enderror
                      
                      <div class="mb-3">
                        <label class="form-label" for="defaultEmail">Quantity</label>
                        <input type="number" name="quantity" class="form-control" id="defaultEmail" required value="{{old('quantity')}}"/>

                        @error('quantity')
                      <div class="alert alert-danger">{{ $message }}
                      </div>
                      @enderror

                       <div class="mb-3">
                        <label class="form-label" for="defaultEmail">Featured Photo</label>
                        <input type="file" name="featured_photo" class="form-control" id="defaultEmail"  value="{{old('featured_photo')}}"/>

                        @error('featured_photo')
                      <div class="alert alert-danger">{{ $message }}
                      </div>
                      @enderror
                      

                      <button class="btn btn-success" type="submit">
                        Submit (browser default)
                      </button>
                    </form>

                   
                  </div>
                </div>
              </div>
          </div>
          <!--end::Container-->
        </div>
        <!--end::App Content-->
      </main>

@endsection