import PlLaw.Ext

/-! DU/2002/1679: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1679
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1967/220" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1974/282" => .uchylony
  | "DU/1990/19" => .uchylony
  | "DU/1991/350" => .obowiazujacy
  | "DU/1995/1" => .uchylony
  | "DU/1996/32" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/2001/1080" => .uchylony
  | "DU/2001/1793" => .obowiazujacy
  | "DU/2002/1146" => .obowiazujacy
  | "DU/2002/1178" => .obowiazujacy
  | "DU/2002/1182" => .obowiazujacy
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2002/1301" => .obowiazujacy
  | "DU/2002/1363" => .uchylony
  | "DU/2002/1387" => .obowiazujacy
  | "DU/2002/1672" => .uchylony
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2002/205" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/693" => .uchylony
  | "DU/2002/732" => .uchylony
  | "DU/2002/89" => .uchylony
  | "DU/2002/968" => .uchylony
  | "DU/2002/980" => .uchylony
  | "DU/2002/984" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/2001/1793"⟩, ⟨53, "DU/2002/1090"⟩, ⟨53, "DU/2002/1178"⟩, ⟨53, "DU/2002/1271"⟩, ⟨53, "DU/2002/1387"⟩, ⟨53, "DU/1966/151"⟩, ⟨61, "DU/2002/676"⟩, ⟨61, "DU/2002/1301"⟩, ⟨61, "DU/2002/1673"⟩, ⟨62, "DU/1974/141"⟩, ⟨64, "DU/1974/141"⟩, ⟨67, "DU/1974/141"⟩, ⟨73, "DU/2002/1271"⟩, ⟨74, "DU/1974/141"⟩, ⟨75, "DU/1974/141"⟩, ⟨76, "DU/1974/141"⟩, ⟨77, "DU/2002/1146"⟩, ⟨78, "DU/1991/350"⟩, ⟨104, "DU/2002/1679"⟩, ⟨105, "DU/1996/32"⟩, ⟨107, "DU/1974/141"⟩, ⟨112, "DU/1997/557"⟩, ⟨113, "DU/1997/776"⟩, ⟨114, "DU/1998/887"⟩, ⟨117, "DU/1998/930"⟩, ⟨126, "DU/1998/1118"⟩, ⟨127, "DU/2002/1182"⟩, ⟨139, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1, "DU/2001/1080"⟩, ⟨1, "DU/2002/89"⟩, ⟨53, "DU/2002/968"⟩, ⟨53, "DU/2002/984"⟩, ⟨53, "DU/2002/1672"⟩, ⟨61, "DU/2002/205"⟩, ⟨61, "DU/2002/732"⟩, ⟨61, "DU/2002/984"⟩, ⟨61, "DU/2002/1363"⟩, ⟨61, "DU/1967/220"⟩, ⟨73, "DU/2002/693"⟩, ⟨73, "DU/2002/1363"⟩, ⟨73, "DU/1974/282"⟩, ⟨77, "DU/2002/980"⟩, ⟨77, "DU/1990/19"⟩, ⟨101, "DU/1995/1"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1679
