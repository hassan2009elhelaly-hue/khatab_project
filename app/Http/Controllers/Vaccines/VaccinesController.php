<?php

namespace App\Http\Controllers\Vaccines;

use App\Http\Controllers\Controller;
use App\Models\vaccines;
use Illuminate\Http\Request;

class VaccinesController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        //
            $Vaccine = vaccines::with('vaccines_doses')->get();
        return response()->json([
            'message' => 'تم  ارسال التطعيمات بنجاح',
            'data'=>$Vaccine,
        ],200);
    }



    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        //
                 $data = $request->validate([
'name' => 'required | string | max:150',
'description'=> 'required | max:150 | string ' ,
'side_effect'=> 'required  ',
'precautions'=> 'required  ',
        ], [
    'name.required' => 'الاسم مطلوب.',
    'name.string' => 'الاسم يجب أن يكون نصاً.',
    'name.max' => 'الاسم يجب ألا يزيد عن 150 حرفاً.',

    'description.required' => 'الوصف مطلوب.',
    'description.string' => 'الوصف يجب أن يكون نصاً.',
    'description.max' => 'الوصف يجب ألا يزيد عن 150 حرفاً.',

    'side_effect.required' => 'الآثار الجانبية مطلوبة.',

    'precautions.required' => 'الاحتياطات مطلوبة.',
]);
        $Vaccine = vaccines::create($data);
        return response()->json([
'message'=>'تم اضافه التطعيمات بنجاح',
'data'=> $Vaccine ,
        ],201);
    }

    /**
     * Display the specified resource.
     */
    public function show(string $id)
    {
        //
            $Vaccine = vaccines::with('vaccines_doses')->find($id);
        return response()->json([
            'message' => 'تم  ارسال التطعيمات بنجاح',
            'data'=>$Vaccine,
        ],200);
    }



    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, string $id)
    {
        //
           $Vaccine = vaccines::with('vaccines_doses')->find($id);
       if(!$Vaccine){
            response()->json([
                'message' => 'لا يوجد تطعيمات',
            ],404);
       }
                    $data = $request->validate([
'name' => 'sometimes | required | string | max:150',
'description'=>  'sometimes | required | max:150 | string ' ,
'side_effect'=> 'sometimes | required',
'precautions'=>  'sometimes | required',
        ], [
    'name.required' => 'الاسم مطلوب.',
    'name.string' => 'الاسم يجب أن يكون نصاً.',
    'name.max' => 'الاسم يجب ألا يزيد عن 150 حرفاً.',

    'description.required' => 'الوصف مطلوب.',
    'description.string' => 'الوصف يجب أن يكون نصاً.',
    'description.max' => 'الوصف يجب ألا يزيد عن 150 حرفاً.',

    'side_effect.required' => 'الآثار الجانبية مطلوبة.',

    'precautions.required' => 'الاحتياطات مطلوبة.',
]);
 $Vaccine->update($data);
 return response()->json([
                'message' => 'تم تعديل بنجاح',
                'data'=>$Vaccine
            ],200);
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(string $id)
    {
        //
            $Vaccine = vaccines::with('vaccines_doses')->find($id);
 if(!$Vaccine){
            response()->json([
                'message' => 'لا يوجد تطعيمات',
            ],404);
       }
        $Vaccine->delete();
return response()->json([
                'message' => 'تم الحذف بنجاح',
                'data'=>$Vaccine
            ],200);
    }

}