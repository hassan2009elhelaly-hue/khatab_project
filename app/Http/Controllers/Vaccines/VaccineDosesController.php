<?php

namespace App\Http\Controllers\Vaccines;

use App\Http\Controllers\Controller;
use App\Models\vaccines;
use App\Models\vaccines_doses;
use Illuminate\Http\Request;
use Illuminate\Validation\Rule;

class VaccineDosesController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        //
            $VaccineDoses = vaccines_doses::with('vaccines')->get();
        return response()->json([
            'message' => 'تم  ارسال بيانات  التطعيمات  بنجاح',
            'data'=>$VaccineDoses,
        ],200);
    }



    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        //
        $data=    $request->validate([
    'does_number' => [
        'required',
        'integer',
        'min:1',
        Rule::unique('vaccines_doses', 'does_number')
            ->where('vaccine_id', $request->vaccine_id),
    ],

    'does_name' => 'required|string|max:255',

    'target_age_months' => 'required|integer|min:0',

    'vaccine_id' => 'required|integer|exists:vaccines,id',

], [
    'does_number.required' => 'رقم الجرعة مطلوب.',
    'does_number.integer' => 'رقم الجرعة يجب أن يكون رقماً صحيحاً.',
    'does_number.min' => 'رقم الجرعة يجب أن يكون أكبر من صفر.',
    'does_number.unique' => 'رقم الجرعة موجود بالفعل لهذا التطعيم.',

    'does_name.required' => 'اسم الجرعة مطلوب.',
    'does_name.string' => 'اسم الجرعة يجب أن يكون نصاً.',
    'does_name.max' => 'اسم الجرعة يجب ألا يزيد عن 255 حرفاً.',

    'target_age_months.required' => 'العمر المستهدف مطلوب.',
    'target_age_months.integer' => 'العمر المستهدف يجب أن يكون رقماً صحيحاً.',
    'target_age_months.min' => 'العمر المستهدف لا يمكن أن يكون أقل من صفر.',

    'vaccine_id.required' => 'يجب اختيار التطعيم.',
    'vaccine_id.integer' => 'رقم التطعيم غير صحيح.',
    'vaccine_id.exists' => 'التطعيم المحدد غير موجود.',
]);
        $VaccineDoses = vaccines_doses::create($data);
        return response()->json([
'message'=>'تم اضافه بيانات التطعيمات بنجاح',
'data'=> $VaccineDoses ,
        ],201);
    }

    /**
     * Display the specified resource.
     */
    public function show(string $id)
    {
        //
            $VaccineDoses = vaccines_doses::with('vaccines')->find($id);
        return response()->json([
            'message' => 'تم  ارسال بيانات التطعيمات بنجاح',
            'data'=>$VaccineDoses,
        ],200);
    }



    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, string $id)
    {
        //
           $VaccineDoses = vaccines_doses::with('vaccines')->find($id);
       if(!$VaccineDoses){
            response()->json([
                'message' => 'لا يوجد تطعيمات',
            ],404);
       }
                $data=    $request->validate([
    'does_number' => [
        'required',
        'integer',
        'min:1',
        Rule::unique('vaccines_doses', 'does_number')
            ->where('vaccine_id', $request->vaccine_id),
    ],

    'does_name' => 'required|string|max:255',

    'target_age_months' => 'required|integer|min:0',

    'vaccine_id' => 'required|integer|exists:vaccines,id',

], [
    'does_number.required' => 'رقم الجرعة مطلوب.',
    'does_number.integer' => 'رقم الجرعة يجب أن يكون رقماً صحيحاً.',
    'does_number.min' => 'رقم الجرعة يجب أن يكون أكبر من صفر.',
    'does_number.unique' => 'رقم الجرعة موجود بالفعل لهذا التطعيم.',

    'does_name.required' => 'اسم الجرعة مطلوب.',
    'does_name.string' => 'اسم الجرعة يجب أن يكون نصاً.',
    'does_name.max' => 'اسم الجرعة يجب ألا يزيد عن 255 حرفاً.',

    'target_age_months.required' => 'العمر المستهدف مطلوب.',
    'target_age_months.integer' => 'العمر المستهدف يجب أن يكون رقماً صحيحاً.',
    'target_age_months.min' => 'العمر المستهدف لا يمكن أن يكون أقل من صفر.',

    'vaccine_id.required' => 'يجب اختيار التطعيم.',
    'vaccine_id.integer' => 'رقم التطعيم غير صحيح.',
    'vaccine_id.exists' => 'التطعيم المحدد غير موجود.',
]);
 $VaccineDoses->update($data);
 return response()->json([
                'message' => 'تم تعديل بنجاح',
                'data'=>$VaccineDoses
            ],200);
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(string $id)
    {
        //
            $VaccineDoses = vaccines_doses::with('vaccines')->find($id);
 if(!$VaccineDoses){
            response()->json([
                'message' => 'لا يوجد تطعيمات',
            ],404);
       }
        $VaccineDoses->delete();
return response()->json([
                'message' => 'تم الحذف بنجاح',
                'data'=>$VaccineDoses
            ],200);
    }

}
