<?php

namespace App\Http\Controllers\Auth;

use App\Http\Controllers\Controller;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;

class AuthController extends Controller
{
    //
    public function register(Request $request){
        $data = $request->validate([
            'name' => 'required | string | max:255 ' ,
            'email' => 'required | email | unique:users,email',
            'password' => 'required | string | min:8 | max:16 | confirmed'
        ],[
             'name.required' => 'الاسم مطلوب.',
    'name.string' => 'الاسم يجب أن يكون نصاً.',
    'name.max' => 'الاسم يجب ألا يزيد عن 255 حرفاً.',

    'email.required' => 'البريد الإلكتروني مطلوب.',
    'email.email' => 'يجب إدخال بريد إلكتروني صحيح.',
    'email.unique' => 'البريد الإلكتروني مستخدم بالفعل.',

    'password.required' => 'كلمة المرور مطلوبة.',
    'password.min' => 'كلمة المرور يجب ألا تقل عن 8 أحرف.',
    'password.max' => 'كلمة المرور يجب ألا تزيد عن 16 حرفاً.',
    'password.confirmed' => 'تأكيد كلمة المرور غير متطابق.',
        ]);
        $data['password'] = Hash::make($data['password']);
        $user = User::create($data);
        $token = $user->createToken('api-token')->plainTextToken;
        return response()->json([
            'message' => 'تم تسجيل بنجاح',
             'data'=> $user,
             'token'=>$token,
             'token_type' => 'Bearer',
        ],201);
    }
    public function login(Request $request){
        $data = $request->validate([
'email'=> 'required',
'password'=> 'required'
        ],[
           'email.required' => 'البريد الإلكتروني مطلوب.',


    'password.required' => 'كلمة المرور مطلوبة.',
  
        ]);
        $user = user::where('email', $data['email'])->first();
        if(!$user || ! Hash::check($data['password'],$user->password)){
            return response()->json([
                'message' => 'البريد الالكروني او كلمه السر خطا',
            ],401);
        }
        $token = $user->createToken('api-token')->plainTextToken;
        return response()->json([
            'message' => 'تم تسجيل دخول بنجاح',
            'user' => $user,
            'Token' => $token,
            'token_type' => 'Bearer',
        ]);
    }
    public function logout(Request $request){
        $request->user()->currentAccessToken()->delete();
        return response()->json([
            'message' => 'تم تسجيل خروج بنجاح',
        ],200);
    }
}
