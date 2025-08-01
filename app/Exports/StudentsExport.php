<?php

namespace App\Exports;

use App\Models\User;
use Maatwebsite\Excel\Concerns\FromCollection;
use Maatwebsite\Excel\Concerns\WithHeadings;

class StudentsExport implements FromCollection, WithHeadings
{
    protected $class;
    protected $search;

    public function __construct($class = null, $search =  null)
    {
        $this->class = $class;
        $this->search = $search;

    }

    public function collection()
    {
        $query = User::role('student');

        if ($this->class) {
            $query->where('class', $this->class);
        }

        if ($this->search) {
            $query->where(function($q) {
                $q->where('name', 'like', '%' . $this->search . '%')
                  ->orWhere('email', 'like', '%' . $this->search . '%');
            });
        }

        return $query->select('email')->get();
    }

    public function headings(): array
    {
        return [
            'email'
        ];
    }
}
