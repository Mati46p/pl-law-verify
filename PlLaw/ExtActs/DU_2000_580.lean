import PlLaw.Ext

/-! DU/2000/580: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_580
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1982/228" => .uchylony
  | "DU/1985/137" => .uchylony
  | "DU/1992/101" => .obowiazujacy
  | "DU/1993/388" => .uchylony
  | "DU/1994/25" => .uchylony
  | "DU/1994/355" => .uchylony
  | "DU/1994/421" => .uchylony
  | "DU/1994/509" => .uchylony
  | "DU/1995/163" => .uchylony
  | "DU/1995/406" => .uchylony
  | "DU/1995/443" => .obowiazujacy
  | "DU/1996/367" => .obowiazujacy
  | "DU/1996/509" => .uchylony
  | "DU/1997/471" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/604" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/751" => .uchylony
  | "DU/1997/752" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/782" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/1997/883" => .uchylony
  | "DU/1998/1064" => .uchylony
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/607" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/180" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/1999/853" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/1999/931" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/551" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨9, "DU/1992/101"⟩, ⟨9, "DU/1995/443"⟩, ⟨9, "DU/1998/668"⟩, ⟨9, "DU/1999/931"⟩, ⟨9, "DU/2000/136"⟩, ⟨26, "DU/2000/136"⟩, ⟨44, "DU/1960/168"⟩, ⟨81, "DU/1999/930"⟩, ⟨81, "DU/1971/114"⟩, ⟨102, "DU/1999/930"⟩, ⟨122, "DU/1999/930"⟩, ⟨123, "DU/1999/930"⟩, ⟨156, "DU/1960/168"⟩, ⟨163, "DU/1997/555"⟩, ⟨163, "DU/1999/931"⟩, ⟨164, "DU/1992/101"⟩, ⟨164, "DU/1995/443"⟩, ⟨164, "DU/1998/668"⟩, ⟨164, "DU/1999/931"⟩, ⟨164, "DU/2000/136"⟩, ⟨165, "DU/1996/367"⟩, ⟨165, "DU/1997/471"⟩, ⟨165, "DU/1997/604"⟩, ⟨165, "DU/1997/679"⟩, ⟨165, "DU/1997/752"⟩, ⟨165, "DU/1997/769"⟩, ⟨165, "DU/1997/782"⟩, ⟨165, "DU/1998/607"⟩, ⟨165, "DU/1998/1118"⟩, ⟨165, "DU/1999/180"⟩, ⟨165, "DU/1999/636"⟩, ⟨165, "DU/1999/853"⟩, ⟨165, "DU/1999/931"⟩, ⟨165, "DU/1999/1255"⟩, ⟨165, "DU/2000/551"⟩, ⟨166, "DU/2000/136"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨9, "DU/1982/228"⟩, ⟨26, "DU/1997/883"⟩, ⟨164, "DU/1982/228"⟩, ⟨165, "DU/1994/25"⟩, ⟨165, "DU/1994/355"⟩, ⟨165, "DU/1994/421"⟩, ⟨165, "DU/1994/509"⟩, ⟨165, "DU/1995/163"⟩, ⟨165, "DU/1995/406"⟩, ⟨165, "DU/1997/751"⟩, ⟨165, "DU/1997/882"⟩, ⟨165, "DU/1998/1064"⟩, ⟨165, "DU/1985/137"⟩, ⟨166, "DU/1997/883"⟩, ⟨168, "DU/1993/388"⟩, ⟨169, "DU/1996/509"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_580
