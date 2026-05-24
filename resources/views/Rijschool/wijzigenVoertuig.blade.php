<!DOCTYPE html>
<html lang="nl">
<head>
    <meta charset="UTF-8">
    <title>Wijzigen voertuiggegevens</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="/css/wireframe.css">
</head>
<body>
<div class="container wireframe mt-4 form-wire" style="margin-left: 0;">
    <h2 class="wire-title">Wijzigen voertuiggegevens</h2>
    
    <form action="{{ route('rijschool.update', ['id' => $voertuig->Id, 'currentInstructeurId' => $instructeur->Id]) }}" method="POST" class="mt-3">
        @csrf
        <input type="hidden" name="currentInstructeurId" value="{{ $instructeur->Id }}">
        <input type="hidden" name="from" value="{{ request()->get('from') }}">

        <div class="mb-3">
            <label class="form-label">Instructeur:</label>
            <select name="instructeur_id" class="form-select">
                @foreach($alleInstructeurs as $ins)
                    <option value="{{ $ins->Id }}" {{ $ins->Id == $instructeur->Id ? 'selected' : '' }}>
                        {{ $ins->Voornaam }} {{ $ins->Tussenvoegsel }} {{ $ins->Achternaam }}
                    </option>
                @endforeach
            </select>
        </div>

        <div class="mb-3">
            <label class="form-label">Type Voertuig:</label>
            <input type="text" class="form-control" value="{{ $voertuig->TypeVoertuig }}" readonly>
        </div>

        <div class="mb-3">
            <label class="form-label">Type:</label>
            <input type="text" name="type" class="form-control" value="{{ $voertuig->Type }}" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Bouwjaar:</label>
            <input type="text" class="form-control" value="{{ \Carbon\Carbon::parse($voertuig->Bouwjaar)->format('Y') }}" readonly>
        </div>

        <div class="mb-3">
            <label class="form-label d-block">Brandstof:</label>
            <div class="form-check form-check-inline">
                <input class="form-check-input" type="radio" name="brandstof" id="diesel" value="Diesel" {{ $voertuig->Brandstof == 'Diesel' ? 'checked' : '' }}>
                <label class="form-check-label" for="diesel">Diesel</label>
            </div>
            <div class="form-check form-check-inline">
                <input class="form-check-input" type="radio" name="brandstof" id="benzine" value="Benzine" {{ $voertuig->Brandstof == 'Benzine' ? 'checked' : '' }}>
                <label class="form-check-label" for="benzine">Benzine</label>
            </div>
            <div class="form-check form-check-inline">
                <input class="form-check-input" type="radio" name="brandstof" id="elektrisch" value="Elektrisch" {{ $voertuig->Brandstof == 'Elektrisch' ? 'checked' : '' }}>
                <label class="form-check-label" for="elektrisch">Elektrisch</label>
            </div>
        </div>

        <div class="mb-3">
            <label class="form-label">Kenteken:</label>
            <input type="text" name="kenteken" class="form-control" value="{{ $voertuig->Kenteken }}" required>
        </div>

        <button type="submit" class="wire-btn">Wijzig</button>
    </form>
</div>
</body>
</html>