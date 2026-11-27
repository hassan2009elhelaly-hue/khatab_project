<?php

namespace App\Http\Middleware;

use App\Models\children;
use App\Models\User;
use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;

class childsession
{
    /**
     * Handle an incoming request.
     *
     * @param  Closure(Request): (Response)  $next
     */
    public function handle(Request $request, Closure $next): Response
    {
       $user = $request->user();

    $child = children::where('id', $request->id)
        ->where('parent_id', $user->id)
        ->exists();

    if (!$child) {
        return response()->json([
            'message' => 'غير مسموح بالدخول',
        ], 403);
    }
        return $next($request);
    }
}
