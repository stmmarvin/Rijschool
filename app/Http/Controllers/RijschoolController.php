<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\RijschoolModel;

class RijschoolController extends Controller
{
    private $model;

    public function __construct()
    {
        $this->model = new RijschoolModel();
    }

    public function index()
    {
        $instructeurs = $this->model->getInstructeurs();
        return view('Rijschool.index', compact('instructeurs'));
    }

    public function gebruikteVoertuigen($id)
    {
        $instructeur = $this->model->getInstructeurById($id);
        if (!$instructeur) {
            abort(404);
        }
        $voertuigen = $this->model->getGebruikteVoertuigen($id);
        return view('Rijschool.gebruikteVoertuigen', compact('instructeur', 'voertuigen'));
    }

    public function beschikbareVoertuigen($instructeurId)
    {
        $instructeur = $this->model->getInstructeurById($instructeurId);
        if (!$instructeur) {
            abort(404);
        }
        $voertuigen = $this->model->getBeschikbareVoertuigen();
        return view('Rijschool.beschikbareVoertuigen', compact('instructeur', 'voertuigen'));
    }

    public function koppelVoertuig($voertuigId, $instructeurId)
    {
        $this->model->koppelVoertuigAanInstructeur($voertuigId, $instructeurId);
        return redirect()->route('rijschool.voertuigen', ['id' => $instructeurId]);
    }

    public function editVoertuig($id, $instructeurId)
    {
        $voertuig = $this->model->getVoertuigById($id);
        $instructeur = $this->model->getInstructeurById($instructeurId);
        $alleInstructeurs = $this->model->getAllInstructeursLijst();
        return view('Rijschool.wijzigenVoertuig', compact('voertuig', 'instructeur', 'alleInstructeurs'));
    }

    public function updateVoertuig(Request $request, $id)
    {
        $currentInstructeurId = $request->get('currentInstructeurId') ?? $request->route('currentInstructeurId');
        $type = $request->input('type');
        $brandstof = $request->input('brandstof');
        $kenteken = $request->input('kenteken');
        $from = $request->input('from');

        $this->model->updateVoertuig($id, $type, $brandstof, $kenteken);

        $newInstructeurId = $request->input('instructeur_id');
        if ($newInstructeurId && $newInstructeurId != $currentInstructeurId) {
            // update assignment to new instructor
            $this->model->updateVoertuigInstructeur($id, $newInstructeurId);
            // After reassigning, redirect back to the original instructor's page
            if ($from === 'beschikbaar') {
                return redirect()->route('rijschool.beschikbaar', ['instructeurId' => $currentInstructeurId]);
            }
            return redirect()->route('rijschool.voertuigen', ['id' => $currentInstructeurId]);
        }

        if ($from === 'beschikbaar') {
            return redirect()->route('rijschool.beschikbaar', ['instructeurId' => $currentInstructeurId]);
        }

        return redirect()->route('rijschool.voertuigen', ['id' => $currentInstructeurId]);
    }
}