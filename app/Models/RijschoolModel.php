<?php

namespace App\Models;

use App\Repositories\Database;

class RijschoolModel
{
    private $db;

    public function __construct()
    {
        $this->db = new Database();
    }

    // Scenario 01: Sorteer instructeurs op aantal sterren aflopend (langste string bovenaan)
    public function getInstructeurs()
    {
        $this->db->query('SELECT Id, Voornaam, Tussenvoegsel, Achternaam, Mobiel, DatumInDienst, AantalSterren, 
                          (SELECT COUNT(*) FROM voertuiginstructeur WHERE InstructeurId = instructeur.Id AND IsActief = 1) AS AantalVoertuigen
                          FROM instructeur 
                          WHERE IsActief = 1 
                          ORDER BY LENGTH(AantalSterren) DESC');
        return $this->db->resultSet();
    }

    public function getInstructeurById($id)
    {
        $this->db->query('SELECT Id, Voornaam, Tussenvoegsel, Achternaam, DatumInDienst, AantalSterren FROM instructeur WHERE Id = :id');
        $this->db->bind(':id', $id);
        return $this->db->single();
    }

    // Gegevens van voertuigen gekoppeld aan instructeur, gesorteerd op Rijbewijscategorie
    public function getGebruikteVoertuigen($instructeurId)
    {
        $this->db->query('SELECT v.Id, v.Kenteken, v.Type, v.Bouwjaar, v.Brandstof, t.TypeVoertuig, t.Rijbewijscategorie 
                          FROM voertuig v
                          INNER JOIN typevoertuig t ON v.TypeVoertuigId = t.Id
                          INNER JOIN voertuiginstructeur vi ON v.Id = vi.VoertuigId
                          WHERE vi.InstructeurId = :instructeurId AND vi.IsActief = 1
                          ORDER BY t.Rijbewijscategorie ASC');
        $this->db->bind(':instructeurId', $instructeurId);
        return $this->db->resultSet();
    }

    // Scenario 03: Selecteer alle voertuigen die nog niet actief zijn toegewezen
    public function getBeschikbareVoertuigen()
    {
        $this->db->query('SELECT v.Id, v.Kenteken, v.Type, v.Bouwjaar, v.Brandstof, t.TypeVoertuig, t.Rijbewijscategorie 
                          FROM voertuig v
                          INNER JOIN typevoertuig t ON v.TypeVoertuigId = t.Id
                          WHERE v.Id NOT IN (SELECT VoertuigId FROM voertuiginstructeur WHERE IsActief = 1)');
        return $this->db->resultSet();
    }

    public function getVoertuigById($id)
    {
        $this->db->query('SELECT v.*, t.TypeVoertuig, vi.InstructeurId 
                          FROM voertuig v
                          INNER JOIN typevoertuig t ON v.TypeVoertuigId = t.Id
                          LEFT JOIN voertuiginstructeur vi ON v.Id = vi.VoertuigId AND vi.IsActief = 1
                          WHERE v.Id = :id');
        $this->db->bind(':id', $id);
        return $this->db->single();
    }

    // Scenario 01: Wijzig type, brandstof en kenteken van een voertuig
    public function updateVoertuig($id, $type, $brandstof, $kenteken)
    {
        $this->db->query('UPDATE voertuig SET Type = :type, Brandstof = :brandstof, Kenteken = :kenteken, DatumGewijzigd = NOW() WHERE Id = :id');
        $this->db->bind(':id', $id);
        $this->db->bind(':type', $type);
        $this->db->bind(':brandstof', $brandstof);
        $this->db->bind(':kenteken', $kenteken);
        return $this->db->execute();
    }

    // Scenario 02: Koppel voertuig aan een andere instructeur
    public function updateVoertuigInstructeur($voertuigId, $nieuwInstructeurId)
    {
        $this->db->query('UPDATE voertuiginstructeur SET InstructeurId = :instructeurId, DatumGewijzigd = NOW() WHERE VoertuigId = :voertuigId AND IsActief = 1');
        $this->db->bind(':voertuigId', $voertuigId);
        $this->db->bind(':instructeurId', $nieuwInstructeurId);
        return $this->db->execute();
    }

    // Scenario 03: Voeg nieuw record toe aan voertuiginstructeur
    public function koppelVoertuigAanInstructeur($voertuigId, $instructeurId)
    {
        $this->db->query('INSERT INTO voertuiginstructeur (VoertuigId, InstructeurId, DatumToekenning, IsActief, Opmerking, DatumAangemaakt, DatumGewijzigd) 
                          VALUES (:voertuigId, :instructeurId, CURDATE(), 1, "Koppeling actief", NOW(), NOW())');
        $this->db->bind(':voertuigId', $voertuigId);
        $this->db->bind(':instructeurId', $instructeurId);
        return $this->db->execute();
    }

    public function getAllInstructeursLijst()
    {
        $this->db->query('SELECT Id, Voornaam, Tussenvoegsel, Achternaam FROM instructeur WHERE IsActief = 1');
        return $this->db->resultSet();
    }
}