<!DOCTYPE html>
<html lang="nl">
<head>
    <meta charset="UTF-8">
    <title>Alle beschikbare voertuigen</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="/css/wireframe.css">
</head>
<body>
<div class="container wireframe mt-4">
    <h2 class="wire-title">Alle beschikbare voertuigen</h2>
    
    <div class="mt-3 mb-3">
        <p class="mb-1">Naam: {{ $instructeur->Voornaam }} {{ $instructeur->Tussenvoegsel }} {{ $instructeur->Achternaam }}</p>
        <p class="mb-1">Datum in dienst: {{ \Carbon\Carbon::parse($instructeur->DatumInDienst)->format('d-m-Y') }}</p>
        <p class="mb-1">Aantal sterren:
            @php $stars = trim($instructeur->AantalSterren ?? ''); @endphp
            @for($i = 0; $i < strlen($stars); $i++)
                <img src="{{ asset('images/icons/star.svg') }}" class="icon-svg" alt="star">
            @endfor
        </p>
            <p class="mb-1">Aantal sterren:
                @php $stars = trim($instructeur->AantalSterren ?? ''); @endphp
                @for($i = 0; $i < strlen($stars); $i++)
                    <i class="bi bi-star-fill text-warning"></i>
                @endfor
            </p>
    </div>

    <table class="table table-bordered align-middle wire-table">
        <thead>
            <tr>
                <th>Type Voertuig</th>
                <th>Type</th>
                <th>Kenteken</th>
                <th>Bouwjaar</th>
                <th>Brandstof</th>
                <th>Rijbewijscategorie</th>
                <th>Toevoegen</th>
            </tr>
        </thead>
        <tbody>
            @foreach($voertuigen as $v)
            <tr>
                <td>{{ $v->TypeVoertuig }}</td>
                <td>{{ $v->Type }}</td>
                <td>{{ $v->Kenteken }}</td>
                <td>{{ \Carbon\Carbon::parse($v->Bouwjaar)->format('Y') }}</td>
                <td>{{ $v->Brandstof }}</td>
                <td>{{ $v->Rijbewijscategorie }}</td>
                <td class="col-icon">
                    <a href="{{ route('rijschool.koppel', ['voertuigId' => $v->Id, 'instructeurId' => $instructeur->Id]) }}" class="wire-btn"><img src="{{ asset('images/icons/plus.svg') }}" class="icon-svg" alt="add"></a>
                    <a href="{{ route('rijschool.edit', ['id' => $v->Id, 'instructeurId' => $instructeur->Id]) }}?from=beschikbaar" class="wire-btn" style="margin-left:8px;"><img src="{{ asset('images/icons/pencil.svg') }}" class="icon-svg" alt="edit"></a>
                </td>
            </tr>
            @endforeach
        </tbody>
    </table>
</div>
</body>
</html>