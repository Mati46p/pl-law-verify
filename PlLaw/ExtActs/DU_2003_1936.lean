import PlLaw.Ext

/-! DU/2003/1936: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_1936
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1997/938" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2003/1936" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/1298" => .obowiazujacy
  | "DU/2020/1320" => .uchylony
  | "DU/2020/1337" => .obowiazujacy
  | "DU/2020/1423" => .obowiazujacy
  | "DU/2020/2027" => .uchylony
  | "DU/2020/2112" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/256" => .uchylony
  | "DU/2020/397" => .uchylony
  | "DU/2020/695" => .obowiazujacy
  | "DU/2020/729" => .uchylony
  | "DU/2020/956" => .obowiazujacy
  | "DU/2021/187" => .obowiazujacy
  | "DU/2021/54" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2020/1337"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2003/1936"⟩, ⟨1, "DU/2020/1337"⟩, ⟨222, "DU/1974/141"⟩, ⟨232, "DU/2020/695"⟩, ⟨232, "DU/2020/1298"⟩, ⟨232, "DU/2020/2320"⟩, ⟨232, "DU/2021/54"⟩, ⟨232, "DU/2021/187"⟩, ⟨232, "DU/1960/168"⟩, ⟨240, "DU/2020/956"⟩, ⟨240, "DU/2020/1423"⟩, ⟨240, "DU/2020/2112"⟩, ⟨240, "DU/2020/2320"⟩, ⟨240, "DU/2001/1148"⟩, ⟨277, "DU/1997/938"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/397"⟩, ⟨222, "DU/2020/1320"⟩, ⟨232, "DU/2020/256"⟩, ⟨240, "DU/2020/729"⟩, ⟨277, "DU/2020/2027"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_1936
