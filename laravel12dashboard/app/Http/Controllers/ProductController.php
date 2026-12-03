<?php

namespace App\Http\Controllers;

use App\Models\Product;
use Illuminate\Http\Request;

class ProductController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
       $products = Product::all();
        return view('backend.products.index', compact('products'));
    }

    /**
     * Show the form for creating a new resource.
     */
    public function create()
    {
        return view('backend.products.create');
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        //dd($request);
        $product = new Product();
        $request->validate([
            'name' =>'required|max:50|min:5',
            'description' => 'required|max:300|min:5',
            'price' => 'required|gt:0',
            'quantity' => 'required|gt:0',
            'photo' => 'image|mimes:jpeg,png,jpg|max:2048',

        ]);

       
    //Data insert
        $imageName = 'PR'.time().'.'.$request->featured_photo->extension();
        //upoad photo
        $request->file('featured_photo')->move(public_path('backend/product_featured_photos'), $imageName);
        
        $product->name = $request->name;
        $product->description = $request->description;
        $product->price = $request->price;
        $product->quantity = $request->quantity;
        $product->featured_photo ='backend/product_featured_photos/'. $imageName;
        //$product->featured_photo = $request->file('featured_photo');

        //Upload photo
        //$request->photo->move(public_path('product_featured_photos'), $imageName);
        

        
        
        
        //dd($request->file('featured_photo'));


        $product->save();
        return redirect("/products")->with('success','Product created successfully');
    }

    /**
     * Display the specified resource.
     */
    public function show(Product $product)
    {
        //
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(Product $product)
    {
        //
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, Product $product)
    {
        //
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(Product $product)
    {
        //dd($product);
        $product->delete();
        return redirect("/products")->with('success','Product deleted successfully');
    }
}
