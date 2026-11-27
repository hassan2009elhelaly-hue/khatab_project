<?php

namespace App\Http\Controllers\Articales;

use App\Http\Controllers\Controller;
use App\Models\articles;
use Illuminate\Http\Request;

class ArticalesController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        //
              $article = articles::with('categories')->get();
        return response()->json([
            'message' => 'تم  ارسال المقالات بنجاح',
            'data'=>$article,
        ],200);
    }



    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        //
           $data = $request->validate([
'title' => 'required | string | max:225',
'content'=> 'required ' ,
'status'=> 'required | in:draft,published',
'category_id'=> 'required | exists:categories,id'
        ], [
    'title.required' => 'عنوان المقال مطلوب.',
    'title.string' => 'عنوان المقال يجب أن يكون نصاً.',
    'title.max' => 'عنوان المقال يجب ألا يزيد عن 225 حرفاً.',

    'content.required' => 'محتوى المقال مطلوب.',

    'status.required' => 'حالة المقال مطلوبة.',
    'status.in' => 'حالة المقال يجب أن تكون مسودة أو منشوراً.',

    'category_id.required' => 'يجب اختيار التصنيف.',
    'category_id.exists' => 'التصنيف المحدد غير موجود.',
]);
        $article = articles::create($data);
        return response()->json([
'message'=>'تم اضافه المقال بنجاح',
'data'=> $article ,
        ],201);
    }

    /**
     * Display the specified resource.
     */
    public function show(string $id)
    {
        //
 $article = articles::with('categories')->find($id);
if(!$article){
            return response()->json([
                'message' => 'لا يوجد مقالات',
            ],404);
}
   return response()->json([
'message'=>'تم ارسال المقال بنجاح',
'data'=> $article ,
        ],200);


    }



    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, string $id)
    {
        //
         $article = articles::with('categories')->find($id);
if(!$article){
            return response()->json([
                'message' => 'لا يوجد مقالات',
            ],404);
}
  $data = $request->validate([
'title' => 'sometimes | required | string | max:150',
'content'=> ' sometimes | required ' ,
'status '=> ' sometimes | required | in:draft,published',
'category_id'=> ' sometimes | required | exists:categories,id'
        ]);
        $article->update($data);
        return response()->json([
'message'=>'تم تعديل المقال بنجاح',
'data'=> $article ,
        ],200);
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(string $id)
    {
        //
           $article = articles::with('categories')->find($id);
if(!$article){
            return response()->json([
                'message' => 'لا يوجد مقالات',
            ],404);
}
   $article->delete();
        return response()->json([
            'message' => 'تم الحذف بنجاح ',
'data'=>$article,
        ],200);
    }
}
