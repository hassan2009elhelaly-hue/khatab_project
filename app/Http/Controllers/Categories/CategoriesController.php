<?php

namespace App\Http\Controllers\Categories;

use App\Http\Controllers\Controller;
use App\Models\articles;
use App\Models\categories;
use Illuminate\Http\Request;

class CategoriesController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        //
               $category = categories::with('articles')->get();
        return response()->json([
            'message' => 'تم  ارسال تصنيف بنجاح',
            'data'=>$category,
        ],200);
    }



    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        //
        $data = $request->validate([
'name'=>'required | string | unique:categories,name | max:100',
        ],[
    'name.required' => 'اسم التصنيف مطلوب.',
    'name.string' => 'اسم التصنيف يجب أن يكون نصاً.',
    'name.unique' => 'اسم التصنيف موجود بالفعل.',
    'name.max' => 'اسم التصنيف يجب ألا يزيد عن 100 حرف.',
]);
        $category = categories::create($data);
        return response()->json([
            'message' => 'تم  اضافه تصنيف بنجاح',
            'data' => $category,
        ], 201);
    }

    /**
     * Display the specified resource.
     */
    public function show(string $id)
    {
        //
        $category = categories::with('articles')->find($id);
if(!$category){
            return response()->json([
                'message' => 'لا يوجد مقالات',
            ],404);
}
   return response()->json([
'message'=>'تم ارسال تصنيف بنجاح',
'data'=> $category ,
        ],200);
    }


    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, string $id)
    {
        //
          //
        $category = categories::with('categories')->find($id);
if(!$category){
            return response()->json([
                'message' => 'لا يوجد تصنيفات',
            ],404);

}
    $data = $request->validate([
'name'=>'required | string | max:100',
        ]);
        $category->update($data);
          return response()->json([
'message'=>'تم تعديل تصنيف بنجاح',
'data'=> $category ,
        ],200);

    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(string $id)
    {
        //
           $category = categories::with('categories')->find($id);

        if(!$category){
            return response()->json([
                'message' => 'لا يوجد تصنيفات',
            ],404);
        }else{
            if($category->articles()->exists()){
                 return response()->json([
              'message'=> 'غير مسموح الحذف ',
            ],409);
            }else{
                $category->delete();
                  return response()->json([
                'message' => 'تم الحذف بنجاح ',
                'data'=> $category
            ],200);
            }
        }

    }
}
