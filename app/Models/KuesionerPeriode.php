<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use App\Models\Prodi;

class KuesionerPeriode extends Model
{
    use HasFactory;

    protected $table = 'kuesioner_periode';

    protected $fillable = [
        'nama_periode',
        'tanggal_mulai',
        'tanggal_selesai',
        'status',
        'target_jurusan',
        'target_role',
        'target_prodi_id',
        'target_jenjang',
        'tujuan',
        'is_active',
    ];

    protected $casts = [
        'tanggal_mulai' => 'date',
        'tanggal_selesai' => 'date',
        'is_active' => 'boolean',
    ];

    /**
     * Relation to Prodi (target program study)
     */
    public function prodi()
    {
        return $this->belongsTo(Prodi::class, 'target_prodi_id');
    }
}