import PlLaw.Ext

/-! DU/2008/1507: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2008_1507
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/934" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2008/1507" => .obowiazujacy
  | "DU/2014/1097" => .uchylony
  | "DU/2017/1321" => .obowiazujacy
  | "DU/2017/1383" => .uchylony
  | "DU/2017/1386" => .obowiazujacy
  | "DU/2017/1523" => .uchylony
  | "DU/2017/1778" => .uchylony
  | "DU/2017/2120" => .obowiazujacy
  | "DU/2017/38" => .obowiazujacy
  | "DU/2017/870" => .uchylony
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/357" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2017/38"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2008/1507"⟩, ⟨2, "DU/2008/1507"⟩, ⟨3, "DU/2017/38"⟩, ⟨6, "DU/1998/887"⟩, ⟨12, "DU/2017/1386"⟩, ⟨12, "DU/2017/2120"⟩, ⟨12, "DU/2018/138"⟩, ⟨12, "DU/2018/357"⟩, ⟨12, "DU/1998/1118"⟩, ⟨14, "DU/1998/887"⟩, ⟨15, "DU/1998/887"⟩, ⟨16, "DU/2017/1321"⟩, ⟨16, "DU/2018/138"⟩, ⟨16, "DU/1997/934"⟩, ⟨16, "DU/1998/887"⟩, ⟨17, "DU/1998/1118"⟩, ⟨19, "DU/1998/1118"⟩, ⟨26, "DU/1998/887"⟩, ⟨27, "DU/1998/1118"⟩, ⟨30, "DU/1998/887"⟩, ⟨44, "DU/1998/1118"⟩, ⟨48, "DU/1998/1118"⟩, ⟨50, "DU/1998/1118"⟩, ⟨71, "DU/1998/1118"⟩, ⟨72, "DU/1998/1118"⟩, ⟨73, "DU/1998/1118"⟩, ⟨81, "DU/1998/1118"⟩, ⟨84, "DU/1998/1118"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1523"⟩, ⟨0, "DU/2014/1097"⟩, ⟨2, "DU/2014/1097"⟩, ⟨6, "DU/2017/1778"⟩, ⟨12, "DU/2017/1383"⟩, ⟨16, "DU/2017/870"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2008_1507
