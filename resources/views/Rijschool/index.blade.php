<!DOCTYPE html>
<html lang="nl">
<head>
    <meta charset="UTF-8">
    <title>Instructeurs in dienst</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="/css/wireframe.css">
</head>
<body>
<div class="container wireframe mt-4">
    <h2 class="wire-title">Instructeurs in dienst</h2>
    <p class="count-badge">Aantal instructeurs: {{ count($instructeurs) }}</p>

    <table class="table table-bordered align-middle mt-3 wire-table">
        <thead>
            <tr>
                <th>Naam</th>
                <th>Mobiel</th>
                <th>Datum in dienst</th>
                <th>Aantal sterren</th>
                <th>Voertuigen</th>
            </tr>
        </thead>
        <tbody>
            @foreach($instructeurs as $ins)
            <tr>
                <td>{{ $ins->Voornaam }} {{ $ins->Tussenvoegsel }} {{ $ins->Achternaam }}</td>
                <td>{{ $ins->Mobiel }}</td>
                <td>{{ \Carbon\Carbon::parse($ins->DatumInDienst)->format('d-m-Y') }}</td>
                <td>
                    @php $stars = trim($ins->AantalSterren ?? ''); @endphp
                    @for($i = 0; $i < strlen($stars); $i++)
                        <img src="{{ asset('images/icons/star.svg') }}" class="icon-svg" alt="star">
                    @endfor
                </td>
                <td class="col-icon">
                    <a href="{{ route('rijschool.voertuigen', ['id' => $ins->Id]) }}" class="wire-btn btn">
                        <img src="{{ asset('images/icons/car.svg') }}" class="icon-svg" alt="car">
                    </a>
                </td>
            </tr>
            @endforeach
        </tbody>
    </table>
</div>
</body>
</html>