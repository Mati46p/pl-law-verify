import PlLaw.Ext

/-! DU/2013/1291: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2013_1291
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/234" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/1807" => .uchylony
  | "DU/2009/1035" => .uchylony
  | "DU/2018/646" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨11, "DU/2018/646"⟩, ⟨16, "DU/2003/535"⟩, ⟨18, "DU/1995/439"⟩, ⟨23, "DU/2003/535"⟩, ⟨25, "DU/2025/620"⟩, ⟨26, "DU/1997/776"⟩, ⟨29, "DU/1991/234"⟩, ⟨35, "DU/1974/141"⟩, ⟨38, "DU/2025/620"⟩, ⟨41, "DU/2025/620"⟩, ⟨45, "DU/1974/141"⟩, ⟨45, "DU/1999/636"⟩, ⟨54, "DU/2018/646"⟩, ⟨56, "DU/2003/535"⟩, ⟨76, "DU/1974/141"⟩, ⟨115, "DU/1974/141"⟩, ⟨116, "DU/1974/141"⟩, ⟨128, "DU/1998/1118"⟩, ⟨135, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨17, "DU/2004/1807"⟩, ⟨217, "DU/2009/1035"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2013_1291
