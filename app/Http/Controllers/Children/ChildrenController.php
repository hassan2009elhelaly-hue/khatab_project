<?php

namespace App\Http\Controllers\Children;

use App\Http\Controllers\Controller;
use App\Models\children;
use Illuminate\Http\Request;

class ChildrenController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        //
        $child = children::with(['user','vaccines_doses:does_name'])->get();
        return response()->json([
            'message' => 'تم  ارسال بيانات بنجاح',
            'data'=>$child,
        ],200);
    }



    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        //
        $data = $request->validate([
'full_name' => 'required | string | max:150',
'date_of_birth'=> 'required | date' ,
'gender'=> 'required | in:male,female',
'parent_id'=> 'required | exists:users,id'
        ]);
        $child = children::create($data);
        return response()->json([
'message'=>'تم اضافه طفل بنجاح',
'data'=> $child ,
        ],201);
        }

    /**
     * Display the specified resource.
     */
    public function show( $id)
    {
        //
        $child = children::with(["vaccines_doses:does_name", "user"])->find($id);
        if(!$child){
            return response()->json([
                'message' => 'لا يوجد اطفال ',
            ],404);
        }
        return response()->json([
            'message' => 'تم  ارسال بيانات بنجاح',
            'data' => $child,
        ], 200);
    }



    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, string $id)
    {
        //
         $child = children::with(["vaccines_doses", "user"])->find($id);
        if(!$child){
            return response()->json([
                'message' => 'لا يوجد اطفال ',
            ],404);
        }else{
                         $data = $request->validate([
'full_name' => ' sometimes| required | string | max:100',
'date_of_birth'=> ' sometimes | required | date' ,
'gender'=> ' sometimes | required | in:male,female',
'parent_id'=> ' sometimes | required | exists:users,id'
        ],[
    'full_name.required' => 'الاسم بالكامل مطلوب.',
    'full_name.string' => 'الاسم بالكامل يجب أن يكون نصاً.',
    'full_name.max' => 'الاسم بالكامل يجب ألا يزيد عن 100 حرف.',

    'date_of_birth.required' => 'تاريخ الميلاد مطلوب.',
    'date_of_birth.date' => 'تاريخ الميلاد غير صحيح.',

    'gender.required' => 'النوع مطلوب.',
    'gender.in' => 'النوع يجب أن يكون ذكر أو أنثى.',

    'parent_id.required' => 'يجب اختيار ولي الأمر.',
    'parent_id.exists' => 'ولي الأمر المحدد غير موجود.',
]);
         $child->update($data);
        return response()->json([
            'message' => 'تم تعديل بنجاح',
            'data' => $child,
        ],200);
        }

    }
    /**
     * Remove the specified resource from storage.
     */
    public function destroy(string $id)
    {
        //
 $child = children::with(["vaccines_doses", "user"])->find($id);
        if(!$child){
            return response()->json([
                'message' => 'لا يوجد اطفال ',
            ],404);
        }
      $child->delete();
        return response()->json([
            'message' => 'تم الحذف بنجاح ',
'data'=>$child,
        ],200);
    }
}
