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
                <h1 class="mb-0 fs-3">Dashboard</h1>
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
             <div class="row">
              <div class="col-12">
                <!--begin::Card-->
                <div class="card mb-4">
                  <!--begin::Card Header-->

                  @session('success')
                  <div class="alert alert-success" role="alert">
                    {{$value}}
                  </div>
                  @endsession

                  <div class="card-header">
                    <div class="row g-2 align-items-center">
                      <div class="col-12 col-md-4">
                        <h3 class="card-title">Product List</h3>
                      </div>
                      <div class="col-12 col-md-8">
                        <div class="d-flex flex-wrap justify-content-md-end gap-2">
                          <div class="input-group input-group-sm w-auto">
                            <span class="input-group-text">
                              <i class="bi bi-search" aria-hidden="true"></i>
                            </span>
                            <input
                              type="search"
                              id="user-search"
                              class="form-control"
                              placeholder="Search users"
                              aria-label="Search users"
                              style="width: 180px"
                            />
                          </div>
                          <select
                            id="user-role-filter"
                            class="form-select form-select-sm w-auto"
                            aria-label="Filter by role"
                          >
                            <option value="all" selected>All roles</option>
                            <option value="administrator">Administrator</option>
                            <option value="editor">Editor</option>
                            <option value="author">Author</option>
                            <option value="subscriber">Subscriber</option>
                          </select>
                         <a
                            href="{{ route('products.create')}}"
                            class="btn btn-sm btn-primary"
                          >
                            <i class="bi bi-person-plus-fill me-1" aria-hidden="true"> </i>
                            New Product
                          </a>
                        </div>
                      </div>
                    </div>
                  </div>
                  <!--end::Card Header-->
                  <!--begin::Card Body-->
                  <div class="card-body p-0">
                    <div class="table-responsive">
                      <table class="table table-hover align-middle m-0">
                        <thead>
                          <tr>
                            <th>ID</th>
                            <th>Photo</th>
                            <th>product</th>
                            <th>price</th>
                            <th>quantity</th>
                            <th class="text-end">Actions</th>
                          </tr>
                        </thead>
                       
                        <tbody>
                             @foreach($products as $pro)
                          <tr>
                            <td>
                              {{$pro['id']}}  
                            </td>
                            <td>
                              <td><a href="{{route('products.show', $pro['id'])}}"><img class="img img-thumbnail rounded-xl" width="60" src="{{$pro['featured_photo']}}" alt=""</td>
                                <td>{{$pro['name']}}</td>
                             
                              
                
                            <td>
                              <span class="badge text-bg-danger"> {{$pro['price']}}</span>
                            </td>
                            <td>
                              <span class="badge text-bg-success">{{$pro['quantity']}}</span>
                            </td>
                            <td>Mar 12, 2025</td>
                            <td class="text-end">
                              <div class="btn-group btn-group-sm">
                                <form action="{{ route('products.destroy', $pro['id']) }}" method="post">
                                 @csrf
                                 @method('DELETE')
                                
                                <button
                                  type="button"
                                  class="btn btn-outline-secondary"
                                  aria-label="Edit Alexander Pierce"
                                >
                                  <i class="bi bi-pencil" aria-hidden="true"> </i>
                                </button>
                                 <button
                                  type="submit"
                                  class="btn btn-outline-danger"
                                  
                                >
                                  <i class="bi bi-trash" aria-hidden="true"> </i>
                                </button>
                                </form>


                                <!-- <a href="{{ route('products.create') }}"
                                  
                                 
                                >
                                  <i class="bi bi-trash" aria-hidden="true"> </i>
                                </a> -->


                              </div>
                            </td>
                          </tr>
                          @endforeach
                          
                        </tbody>
                      </table>
                    </div>
                    <!-- /.table-responsive -->
                  </div>
                  <!--end::Card Body-->
                  <!--begin::Card Footer-->
                  <div class="card-footer clearfix">
                    <div class="float-start pt-1 fs-7 text-body-secondary">
                      Showing 1 to 9 of 42 users
                    </div>
                    <ul class="pagination pagination-sm m-0 float-end">
                      <li class="page-item disabled">
                        <a class="page-link" href="#" aria-label="Previous"> &laquo; </a>
                      </li>
                      <li class="page-item active">
                        <a class="page-link" href="#">1</a>
                      </li>
                      <li class="page-item">
                        <a class="page-link" href="#">2</a>
                      </li>
                      <li class="page-item">
                        <a class="page-link" href="#">3</a>
                      </li>
                      <li class="page-item">
                        <a class="page-link" href="#">4</a>
                      </li>
                      <li class="page-item">
                        <a class="page-link" href="#">5</a>
                      </li>
                      <li class="page-item">
                        <a class="page-link" href="#" aria-label="Next"> &raquo; </a>
                      </li>
                    </ul>
                  </div>
                  <!--end::Card Footer-->
                </div>
                <!--end::Card-->
              </div>
              <!-- /.col -->
            </div>
          </div>
          <!--end::Container-->
        </div>
        <!--end::App Content-->
      </main>

@endsection